# homebrew-codechi

The Homebrew tap for the Code Chi tools.

```bash
brew install codedaptive/codechi/ccjin
brew install codedaptive/codechi/cctao
brew install codedaptive/codechi/ccting
brew install codedaptive/codechi/ccwuji
```

| Formula | Program | Source |
|---|---|---|
| `ccjin` | Code Chi Jin: runs a repository's tests and builds and keeps a receipt of each run | [codedaptive/jin](https://github.com/codedaptive/jin) |
| `cctao` | Code Chi Tao: checks code against the rules a repository has chosen | [codedaptive/tao](https://github.com/codedaptive/tao) |
| `ccting` | Code Chi Ting: code intelligence for a repository | [codedaptive/tessera](https://github.com/codedaptive/tessera) |
| `ccwuji` | Code Chi Wuji: writes version-control history for agent teams, with plain git | [codedaptive/wuji](https://github.com/codedaptive/wuji) |

Each formula installs the macOS or Linux archive from the tool's latest stable release.

## How the formulas stay current

`scripts/update-formula.sh <tool> <tag>` reads the release's `checksums.txt` and rewrites that formula's version and
sha256 sums. The `Update formulas` workflow runs it when a tool's release workflow sends a `repository_dispatch`, and
once a day to catch up. A tag with a qualifier (`v1.2.0-rc1`) never reaches the tap.

The formulas start at version `0.0.0` with zero sums. They install only after the first update.
