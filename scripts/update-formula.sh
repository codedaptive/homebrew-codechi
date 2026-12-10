#!/usr/bin/env bash
#
# scripts/update-formula.sh <tool> <tag>
#
# Rewrites Formula/<tool>.rb to a release: the version and the four sha256 sums,
# read from that release's checksums.txt. Nothing is downloaded but checksums.txt.
#
#   ./scripts/update-formula.sh ccwuji v0.9.2
#
# <tool> is ccjin, cctao, ccting or ccwuji. <tag> is a stable tag (vMAJOR.MINOR.PATCH);
# a tag with a qualifier is refused, because the tap carries stable releases only.
# Needs curl and python3. Runs the same on macOS and Linux.
set -euo pipefail

if [ "$#" -ne 2 ]; then
  echo "usage: $0 <ccjin|cctao|ccting|ccwuji> <vMAJOR.MINOR.PATCH>" >&2
  exit 2
fi
TOOL="$1"
TAG="$2"

case "$TOOL" in
  ccjin)  REPO="codedaptive/jin" ;;
  cctao)  REPO="codedaptive/tao" ;;
  ccting) REPO="codedaptive/tessera" ;;
  ccwuji) REPO="codedaptive/wuji" ;;
  *) echo "update-formula: unknown tool '$TOOL'" >&2; exit 2 ;;
esac
if ! printf '%s' "$TAG" | grep -Eq '^v[0-9]+\.[0-9]+\.[0-9]+$'; then
  echo "update-formula: '$TAG' is not a stable tag (vMAJOR.MINOR.PATCH)" >&2
  exit 2
fi

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
FORMULA="$SCRIPT_DIR/../Formula/$TOOL.rb"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

curl -fsSL "https://github.com/$REPO/releases/download/$TAG/checksums.txt" -o "$TMP/checksums.txt" \
  || { echo "update-formula: no checksums.txt for $REPO $TAG" >&2; exit 1; }

# One sum per archive; a missing one stops the update, so a half-built release
# never reaches the formula.
sum_of() {
  awk -v name="$1" '$2 == name { print $1; found=1; exit } END { if (!found) exit 1 }' "$TMP/checksums.txt" \
    || { echo "update-formula: $1 is not in checksums.txt" >&2; exit 1; }
}
# The order is the order the sha256 lines sit in the formula:
# macOS arm64, macOS x86_64, Linux x86_64, Linux arm64.
MACOS_ARM64="$(sum_of "$TOOL-$TAG-macos-arm64.tar.gz")"
MACOS_X86_64="$(sum_of "$TOOL-$TAG-macos-x86_64.tar.gz")"
LINUX_X86_64="$(sum_of "$TOOL-$TAG-linux-x86_64.tar.gz")"
LINUX_ARM64="$(sum_of "$TOOL-$TAG-linux-arm64.tar.gz")"

python3 -I - "$FORMULA" "${TAG#v}" "$MACOS_ARM64" "$MACOS_X86_64" "$LINUX_X86_64" "$LINUX_ARM64" <<'PY'
import sys

path, version, *sums = sys.argv[1:]
with open(path) as f:
    lines = f.read().split("\n")

out, version_lines, sha_lines = [], 0, 0
for line in lines:
    if line.startswith('  version "'):
        line = '  version "%s"' % version
        version_lines += 1
    elif line.startswith('      sha256 "'):
        if sha_lines >= len(sums):
            sys.exit("update-formula: more sha256 lines than archives")
        line = '      sha256 "%s"' % sums[sha_lines]
        sha_lines += 1
    out.append(line)

if version_lines != 1 or sha_lines != 4:
    sys.exit("update-formula: expected 1 version line and 4 sha256 lines, found %d and %d" % (version_lines, sha_lines))
with open(path, "w") as f:
    f.write("\n".join(out))
PY

echo "$TOOL formula is at $TAG"
