#!/bin/sh
# Print the next zero-padded decision record number for a folder.
# Usage: next-number.sh <decisions-folder>
# Scans files named NNNN-*.md and prints the highest number plus one (e.g. 0007).
# Prints 0001 if the folder is empty or doesn't exist yet.

set -eu

if [ "$#" -ne 1 ]; then
  echo "usage: $0 <decisions-folder>" >&2
  exit 2
fi

dir=$1
max=0

if [ -d "$dir" ]; then
  for f in "$dir"/[0-9][0-9][0-9][0-9]-*.md; do
    [ -e "$f" ] || continue
    base=${f##*/}
    num=${base%%-*}
    # Strip leading zeros so the shell doesn't read it as octal.
    n=$(printf '%s\n' "$num" | sed 's/^0*//')
    [ -n "$n" ] || n=0
    if [ "$n" -gt "$max" ]; then
      max=$n
    fi
  done
fi

printf '%04d\n' $((max + 1))
