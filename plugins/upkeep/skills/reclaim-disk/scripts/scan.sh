#!/usr/bin/env bash
# scan.sh: disk report for the reclaim-disk skill. Read-only by design.
#
# Reports free space, shared caches under $HOME, and for each git worktree:
# detected stacks, cache folders with sizes, uncommitted file count, position
# against the base branch, commits that no ref reaches, and a label.
# Nothing is deleted or written. Every git call passes --no-optional-locks so
# a scan can't grab index.lock from a session working in the same tree.
# Targets bash 3.2 (stock macOS) and Linux.

set -uo pipefail

usage() {
  cat <<'EOF'
Usage: scan.sh [--fast] [--extra PATH]...

  --fast         list caches without measuring them (no du)
  --extra PATH   report another regenerable folder; relative paths are
                 looked up in each worktree, absolute ones checked once
  -h, --help     print this message
EOF
}

QUICK=no
EXTRA=()
while [ "$#" -gt 0 ]; do
  case $1 in
    --fast) QUICK=yes; shift ;;
    --extra)
      if [ "$#" -lt 2 ]; then echo "scan.sh: --extra expects a PATH" >&2; exit 2; fi
      EXTRA+=("$2"); shift 2 ;;
    -h | --help) usage; exit 0 ;;
    *) echo "scan.sh: unrecognised argument '$1' (try --help)" >&2; exit 2 ;;
  esac
done

TAB=$(printf '\t')

# --- small helpers -----------------------------------------------------------

# Turn a KB count into a short label like "3.2 GB".
pretty_kb() {
  awk -v n="$1" 'BEGIN {
    split("KB MB GB TB", unit, " "); i = 1
    while (n >= 1024 && i < 4) { n = n / 1024; i++ }
    if (i == 1) printf "%d %s", n, unit[i]; else printf "%.1f %s", n, unit[i]
  }'
}

# Replace a leading $HOME with ~ for display.
nice_path() { printf '%s' "${1/#$HOME/~}"; }

# Total KB of the given paths; prints nothing in --fast mode or on failure.
kb_of() {
  if [ "$QUICK" = yes ]; then return 0; fi
  du -sk "$@" 2>/dev/null | awk '{ t += $1 } END { if (NR > 0) print t }'
}

# Size column text for a KB value.
size_cell() {
  if [ "$QUICK" = yes ]; then echo "(found)"
  elif [ -n "$1" ]; then pretty_kb "$1"
  else echo "(no access)"; fi
}

gitq() { git --no-optional-locks "$@"; }

# First line printed by a tool, if that tool is installed.
ask_tool() {
  command -v "$1" >/dev/null 2>&1 || return 0
  "$@" 2>/dev/null | sed -n 1p
}

# --- 1. free space -----------------------------------------------------------

printf '### Free space\n'
df -h . 2>/dev/null || df -h
printf '\n'

# --- 2. shared caches in the home folder -------------------------------------

SHARED=()
note_cache() {   # note_cache <label> <dir>
  if [ -n "$2" ] && [ -d "$2" ]; then SHARED+=("$1$TAB$2"); fi
}

if [ "$(uname -s)" = Darwin ]; then
  LIBC="$HOME/Library/Caches"
  note_cache "Xcode DerivedData" "$HOME/Library/Developer/Xcode/DerivedData"
  note_cache "CocoaPods" "$LIBC/CocoaPods"
  note_cache "SwiftPM" "$LIBC/org.swift.swiftpm"
else
  LIBC="${XDG_CACHE_HOME:-$HOME/.cache}"
fi
note_cache "pip" "$LIBC/pip"
note_cache "Yarn" "$LIBC/Yarn"
note_cache "Yarn" "$LIBC/yarn"
npm_dir=$(ask_tool npm config get cache)
note_cache "npm" "${npm_dir:-$HOME/.npm}"
note_cache "pnpm store" "$(ask_tool pnpm store path)"
note_cache "uv" "$(ask_tool uv cache dir)"
note_cache "Go modules" "$(ask_tool go env GOMODCACHE)"
note_cache "Go build" "$(ask_tool go env GOCACHE)"
note_cache "Cargo registry" "$HOME/.cargo/registry"
note_cache "Gradle" "$HOME/.gradle/caches"
note_cache "Maven" "$HOME/.m2/repository"
for x in ${EXTRA[@]+"${EXTRA[@]}"}; do
  case $x in
    /*) note_cache "from house file" "$x" ;;
    "~"/*) note_cache "from house file" "$HOME/${x#"~/"}" ;;
  esac
done

printf '### Shared caches (regenerable)\n'
if [ "${#SHARED[@]}" -eq 0 ]; then
  printf '  nothing found\n'
fi
for row in ${SHARED[@]+"${SHARED[@]}"}; do
  label=${row%%"$TAB"*}; dir=${row#*"$TAB"}
  printf '  %-11s %-18s %s\n' "$(size_cell "$(kb_of "$dir")")" "$label" "$(nice_path "$dir")"
done
printf '\n'

# --- 3. worktrees ------------------------------------------------------------

if ! gitq rev-parse --is-inside-work-tree >/dev/null 2>&1 &&
   ! gitq rev-parse --git-dir >/dev/null 2>&1; then
  printf 'This folder is not in a git repository, so there are no worktrees to check.\n'
  exit 0
fi

CURRENT=$(gitq rev-parse --show-toplevel 2>/dev/null || echo "")
GITDIR=$(gitq rev-parse --git-common-dir)
MAIN_TREE=$(cd "$GITDIR/.." && pwd -P)

# Base branch: origin's default if known, then the usual names.
BASE=""
origin_head=$(gitq symbolic-ref --quiet --short refs/remotes/origin/HEAD 2>/dev/null || true)
for candidate in $origin_head origin/main origin/master main master; do
  if gitq rev-parse --verify --quiet "${candidate}^{commit}" >/dev/null 2>&1; then
    BASE=$candidate
    break
  fi
done

# Parse the porcelain listing into "path<TAB>branch" records.
RECORDS=$(gitq worktree list --porcelain | awk '
  function flush() { if (p != "") print p "\t" b }
  /^worktree / { flush(); p = substr($0, 10); b = "?" ; next }
  /^branch /   { b = $2; sub("^refs/heads/", "", b); next }
  /^detached$/ { b = "detached HEAD"; next }
  /^bare$/     { b = "bare"; next }
  END          { flush() }')

ALL_TREES=()
while IFS="$TAB" read -r p _; do
  [ -n "$p" ] && ALL_TREES+=("$p")
done <<EOF
$RECORDS
EOF

# Stack names found from marker files near the top of a tree.
stacks_in() {
  local markers out=""
  markers=$(find "$1" -maxdepth 3 \
      \( -name .git -o -name node_modules -o -name target -o -name .build -o -name .venv \) -prune \
      -o -print 2>/dev/null | sed 's|.*/||' | sort -u)
  has() { printf '%s\n' "$markers" | grep -Eq "$1"; }
  has '^package\.json$' && out="$out node"
  has '^next\.config\.' && out="$out next"
  has '^Package\.swift$' && out="$out swift"
  has '\.xcodeproj$' && out="$out xcode"
  has '^Podfile$' && out="$out cocoapods"
  has '^Cargo\.toml$' && out="$out rust"
  has '^pom\.xml$' && out="$out maven"
  has '^(settings|build)\.gradle(\.kts)?$' && out="$out gradle"
  has '^(pyproject\.toml|requirements\.txt|setup\.py)$' && out="$out python"
  has '^go\.mod$' && out="$out go"
  printf '%s' "${out# }"
}

# Is a candidate folder really generated output? Returns 0 if so.
is_generated() {
  local tree=$1 dir=$2 rel base up
  rel=${dir#"$tree"/}; base=${dir##*/}; up=${dir%/*}
  case $base in
    target) [ -f "$up/Cargo.toml" ] || [ -f "$up/pom.xml" ] || return 1 ;;
    .build) [ -f "$up/Package.swift" ] || return 1 ;;
    venv) [ -f "$dir/pyvenv.cfg" ] || return 1 ;;
  esac
  case $base in
    dist | build | target | Pods)
      # Anything tracked inside means it holds real files.
      if gitq -C "$tree" ls-files -- "$rel" 2>/dev/null | grep -q .; then return 1; fi ;;
  esac
  case $base in
    dist | build)
      # These names are too common to trust unless .gitignore covers them.
      gitq -C "$tree" check-ignore -q -- "$rel" 2>/dev/null || return 1 ;;
  esac
  return 0
}

# Cache folders inside one worktree, one per line, other worktrees skipped.
caches_in() {
  local tree=$1 other skip=(-name .git)
  for other in "${ALL_TREES[@]}"; do
    if [ "$other" != "$tree" ]; then skip+=(-o -path "$other"); fi
  done
  {
    find "$tree" -maxdepth 5 \( "${skip[@]}" \) -prune -o -type d \( \
        -name node_modules -o -name .next -o -name .nuxt -o -name .output -o -name .svelte-kit \
        -o -name .turbo -o -name .parcel-cache -o -name dist -o -name build \
        -o -name .build -o -name DerivedData -o -name Pods \
        -o -name target -o -name .gradle \
        -o -name .venv -o -name venv -o -name __pycache__ -o -name .pytest_cache \
        -o -name .mypy_cache -o -name .ruff_cache -o -name .tox \
      \) -print -prune 2>/dev/null |
      while IFS= read -r d; do
        if is_generated "$tree" "$d"; then printf '%s\n' "$d"; fi
      done
    for other in ${EXTRA[@]+"${EXTRA[@]}"}; do
      case $other in
        /* | "~"/*) ;;
        *) [ -d "$tree/$other" ] && printf '%s\n' "$tree/$other" ;;
      esac
    done
  } | awk '!seen[$0]++'
}

# Decide a label for one worktree. Sets LABEL and REASON.
judge() {
  local tree=$1 dirty=$2 orphans=$3 merged=$4 branch=$5
  if [ "$tree" = "$MAIN_TREE" ]; then LABEL=PROTECTED; REASON="primary checkout"; return; fi
  if [ -n "$CURRENT" ] && [ "$tree" = "$CURRENT" ]; then LABEL=PROTECTED; REASON="scan was run from here"; return; fi
  if [ "$dirty" != 0 ]; then LABEL=HANDS-OFF; REASON="$dirty uncommitted path(s); its caches can still go"; return; fi
  if [ -z "$orphans" ]; then LABEL=UNKNOWN; REASON="could not count unreachable commits"; return; fi
  if [ "$orphans" != 0 ]; then LABEL=HANDS-OFF; REASON="$orphans commit(s) reachable from no ref; create a branch first"; return; fi
  LABEL=REMOVABLE
  if [ "$merged" = yes ]; then REASON="clean and already in $BASE"
  else REASON="clean; history stays on branch '$branch', not merged yet"; fi
}

TABLE=""
gone=0
count=$(printf '%s\n' "$RECORDS" | grep -c .)

printf '### Worktrees: %s found, compared with %s\n' "$count" "${BASE:-(no base branch)}"

while IFS="$TAB" read -r tree branch; do
  [ -n "$tree" ] || continue
  printf '\n* %s  (%s)\n' "$(nice_path "$tree")" "$branch"

  if [ ! -d "$tree" ]; then
    gone=$((gone + 1))
    printf '    label: MISSING (directory deleted; git worktree prune clears the entry, frees 0)\n'
    TABLE="${TABLE}0${TAB}MISSING${TAB}$tree"$'\n'
    continue
  fi
  if [ "$branch" = bare ]; then
    printf '    label: PROTECTED (bare repository)\n'
    continue
  fi

  if ! porcelain=$(gitq -C "$tree" status --porcelain 2>/dev/null); then
    printf '    label: UNKNOWN (git status errored; leave it)\n'
    TABLE="${TABLE}0${TAB}UNKNOWN${TAB}$tree"$'\n'
    continue
  fi
  dirty=$(printf '%s' "$porcelain" | grep -c . || true)

  behind="?"; ahead="?"; merged="?"
  if [ -n "$BASE" ]; then
    lr=$(gitq -C "$tree" rev-list --left-right --count "$BASE...HEAD" 2>/dev/null || true)
    if [ -n "$lr" ]; then behind=${lr%%[[:space:]]*}; ahead=${lr##*[[:space:]]}; fi
    if gitq -C "$tree" merge-base --is-ancestor HEAD "$BASE" 2>/dev/null; then merged=yes; else merged=no; fi
  fi
  # Commits only HEAD can reach: they would survive removal in the reflog alone.
  orphans=$(gitq -C "$tree" rev-list HEAD --not --remotes --tags --branches 2>/dev/null | grep -c . || true)
  gitq -C "$tree" rev-parse --verify --quiet HEAD >/dev/null 2>&1 || orphans=""

  printf '    changes: %s uncommitted | %s ahead, %s behind | merged: %s | unreachable commits: %s\n' \
    "$dirty" "$ahead" "$behind" "$merged" "${orphans:-?}"

  judge "$tree" "$dirty" "$orphans" "$merged" "$branch"
  printf '    label: %s (%s)\n' "$LABEL" "$REASON"

  st=$(stacks_in "$tree")
  printf '    stacks: %s\n' "${st:-(none recognised)}"

  sum=0; pyc_dirs=(); found=0
  while IFS= read -r c; do
    [ -n "$c" ] || continue
    found=1
    if [ "${c##*/}" = __pycache__ ]; then pyc_dirs+=("$c"); continue; fi
    kb=$(kb_of "$c"); sum=$((sum + ${kb:-0}))
    printf '      %-11s %s\n' "$(size_cell "$kb")" "${c#"$tree"/}"
  done <<EOF
$(caches_in "$tree")
EOF
  if [ "${#pyc_dirs[@]}" -gt 0 ]; then
    kb=$(kb_of "${pyc_dirs[@]}"); sum=$((sum + ${kb:-0}))
    printf '      %-11s %s\n' "$(size_cell "$kb")" "__pycache__ x${#pyc_dirs[@]}"
  fi
  if [ "$found" = 0 ]; then
    printf '      (no cache folders)\n'
  elif [ "$QUICK" = no ]; then
    printf '    regenerable here: %s\n' "$(pretty_kb "$sum")"
  fi
  TABLE="$TABLE$sum$TAB$LABEL$TAB$tree"$'\n'
done <<EOF
$RECORDS
EOF

printf '\n### Ranking by regenerable size\n'
[ "$QUICK" = yes ] && printf '  (--fast given: sizes not measured)\n'
printf '%s' "$TABLE" | grep . | sort -t "$TAB" -k1,1nr |
  while IFS="$TAB" read -r kb label tree; do
    if [ "$QUICK" = yes ]; then shown="-"; else shown=$(pretty_kb "$kb"); fi
    printf '  %-11s %-10s %s\n' "$shown" "$label" "$(nice_path "$tree")"
  done
if [ "$gone" -gt 0 ]; then printf '  %s registered worktree(s) are missing on disk.\n' "$gone"; fi

printf '\nReport only; no files were changed. Confirm which worktrees other sessions are using before deleting.\n'
exit 0
