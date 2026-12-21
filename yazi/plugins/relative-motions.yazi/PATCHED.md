# Patched copy of dedukun/relative-motions.yazi

From https://github.com/dedukun/relative-motions.yazi at a603d9e (MIT, see
LICENSE). The only change: every `ya.mgr_emit(...)` is now `ya.emit(...)`.
Current yazi removed `ya.mgr_emit`, so upstream's counts (4j, 3gg, 2dd) do
nothing. If upstream fixes it, delete this folder and its link line in
install.sh, and put it back in package.toml with `ya pkg add dedukun/relative-motions`.
