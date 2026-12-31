# Code Chi for Homebrew

Install prebuilt Code Chi tools on Apple Silicon Macs and Linux (ARM64 or x86-64).

```sh
brew tap codedaptive/codechi
brew install codedaptive/codechi/ccwuji
brew test codedaptive/codechi/ccwuji
```

If Homebrew asks for trust, review the formula and use `brew trust --formula codedaptive/codechi/ccwuji` for that tool. Substitute any name below.

| Formula | Purpose | Releases |
|---|---|---|
| [ccjin](Formula/ccjin.rb) | Run tests and builds and record results | [Jin](https://github.com/codedaptive/jin/releases) |
| [cctao](Formula/cctao.rb) | Coordinate lint checks | [Tao](https://github.com/codedaptive/tao/releases) |
| [ccting](Formula/ccting.rb) | Find symbols, callers and affected code | [Ting](https://github.com/codedaptive/ting/releases) |
| [ccwuji](Formula/ccwuji.rb) | Manage version history and working folders | [Wuji](https://github.com/codedaptive/wuji/releases) |
| [ccxiu](Formula/ccxiu.rb) | Refactor source code | [Xiu](https://github.com/codedaptive/xiu/releases) |

Check the packaged version with `brew info codedaptive/codechi/ccjin`. The tap may trail a newer source tag or a release missing a platform. In particular, the Linux-only `cjin` 2.0.17 release cannot replace the cross-platform `ccjin` package.

## Release updates

Each formula downloads an archive from a stable `vX.Y.Z` release. The repository default branch can advance independently. The release must include all three platform archives, each containing the named executable, and a Minisign-verified `checksums.txt` matching the SHA-256 digests on GitHub.

The workflow handles release notifications and checks daily for missed updates. An incomplete release leaves the previous formula in place. Other tools can still update. Maintainers can run the same check locally with GitHub CLI, Python 3.9 or later, Minisign and curl.

```sh
./scripts/update-formula.sh ccwuji v1.3.1
git diff -- Formula/ccwuji.rb
```

Verify a new package in a clean Homebrew installation with `brew install` and `brew test` before announcing it.
