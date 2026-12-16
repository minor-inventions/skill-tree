# Rebuildable caches

What the scan looks for, and how each comes back. All of these hold no source. Delete the
exact folder named, never its parent.

## Inside a worktree

| Stack | Folder | Comes back with |
|---|---|---|
| Node / JS | `node_modules` | `npm ci`, `pnpm install`, `yarn install`, `bun install` |
| Next.js | `.next` | the next `dev` or `build` |
| Nuxt | `.nuxt`, `.output` | the next `dev` or `build` |
| Vite, bundlers | `dist`, `build`, `.turbo`, `.parcel-cache`, `.vite` | the next build |
| Swift (SwiftPM) | `.build` | `swift build` |
| Xcode (per project) | `DerivedData` inside the repo, if the project points there | the next Xcode build |
| iOS (CocoaPods) | `Pods` | `pod install` |
| Rust | `target` (with `Cargo.toml` beside it) | `cargo build` |
| Java / Kotlin (Maven) | `target` (with `pom.xml` beside it) | `mvn package` |
| Java / Kotlin (Gradle) | `build`, `.gradle` | the next Gradle build |
| Python | `.venv`, `venv`, `__pycache__`, `.pytest_cache`, `.mypy_cache`, `.ruff_cache`, `.tox` | recreate the venv and reinstall; the rest refill on run |
| Go | (none in repo) | see machine caches |

`dist` and `build` are rebuildable only when the build writes them. Some repos commit a
`build/` folder or keep hand-written files there: check `git ls-files <folder>` returns
nothing before proposing it.

## Machine-wide

| Cache | Default path | Clear with |
|---|---|---|
| Xcode DerivedData | `~/Library/Developer/Xcode/DerivedData` | quit Xcode, then delete its contents; every project rebuilds from scratch |
| npm | `npm config get cache` (usually `~/.npm`) | `npm cache clean --force` |
| pnpm store | `pnpm store path` | `pnpm store prune` |
| Yarn | `yarn cache dir` | `yarn cache clean` |
| CocoaPods | `~/Library/Caches/CocoaPods` | `pod cache clean --all` |
| SwiftPM | `~/Library/Caches/org.swift.swiftpm` | delete it |
| Cargo registry | `~/.cargo/registry` | delete `cache/` and `src/` under it |
| Gradle | `~/.gradle/caches` | delete it with no Gradle daemon running |
| Maven | `~/.m2/repository` | delete it; next build re-downloads |
| pip | `pip cache dir` | `pip cache purge` |
| uv | `uv cache dir` | `uv cache clean` |
| Go modules | `go env GOMODCACHE` | `go clean -modcache` |
| Go build | `go env GOCACHE` | `go clean -cache` |

On Linux, `~/Library/Caches/...` paths live under `~/.cache/` instead.

## Repo-specific

The house file's Local disk section may list more (a per-worktree build folder, a model
download folder). Pass each to the scan with `--extra <path>`; a relative path is checked
inside every worktree, an absolute one once.
