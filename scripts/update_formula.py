"""Refresh one formula from the checksums of a published stable GitHub release."""
import json
import re
import subprocess
import sys
import tempfile
from pathlib import Path

TOOLS = ("ccjin", "cctao", "ccting", "ccwuji", "ccxiu")
PLATFORMS = ("macos-arm64", "linux-arm64", "linux-x86_64")


def require(condition, message):
    if not condition:
        raise ValueError(message)


def update(tool, tag):
    require(tool in TOOLS, "Unknown formula")
    require(re.fullmatch(r"v[0-9]+\.[0-9]+\.[0-9]+", tag), "Expected a stable vX.Y.Z tag")
    repo = "codedaptive/" + tool[2:]
    path = Path(__file__).resolve().parents[1] / "Formula" / (tool + ".rb")
    original = path.read_text()
    version = re.findall(r'^  version "([0-9.]+)"$', original, re.M)
    require(len(version) == 1, "Expected one version")
    require(tuple(map(int, tag[1:].split("."))) >= tuple(map(int, version[0].split("."))),
            "Refusing to downgrade the formula")
    release = json.loads(subprocess.check_output(
        ["gh", "api", f"repos/{repo}/releases/tags/{tag}"]))
    require(release["tag_name"] == tag and not release["draft"] and not release["prerelease"],
            "Expected a published stable release")
    assets = {a["name"]: a for a in release["assets"] if a["state"] == "uploaded"}
    base = f"https://github.com/{repo}/releases/download"
    with tempfile.TemporaryDirectory() as folder:
        manifest = Path(folder) / "checksums.txt"
        for name in ("checksums.txt", "checksums.txt.minisig"):
            require(name in assets, f"Missing {name}")
            subprocess.run(["curl", "-fsSL", "--retry", "2", "-o", str(Path(folder) / name),
                            f"{base}/{tag}/{name}"], check=True)
        key = Path(__file__).with_name("minisign.pub")
        subprocess.run(["minisign", "-Vm", str(manifest), "-p", str(key)], check=True)
        sums = manifest.read_text().splitlines()
    result = original.replace(f'  version "{version[0]}"', f'  version "{tag[1:]}"')
    binary = tool
    if tool == "ccjin" and any(name.startswith("cjin-") for name in assets):
        binary = "cjin"
        result = result.replace("/ccjin-v#{version}", "/cjin-v#{version}")
        result = result.replace('    bin.install "ccjin"', '    bin.install "cjin"\n    bin.install_symlink "cjin" => "ccjin"')
    for platform in PLATFORMS:
        name = f"{binary}-{tag}-{platform}.tar.gz"
        if name not in assets:
            print(f"Missing archive {name}", file=sys.stderr)
            sys.exit(3)
        hashes = [fields[0] for row in sums if len(fields := row.split()) == 2
                  and fields[1].lstrip("*") == name]
        require(len(hashes) == 1 and re.fullmatch("[a-fA-F0-9]{64}", hashes[0]),
                f"Expected one SHA-256 for {name}")
        digest = hashes[0].lower()
        require(assets[name].get("digest") == "sha256:" + digest, f"Digest mismatch for {name}")
        url = base + "/v#{version}/" + name.replace(tag, "v#{version}")
        pattern = r'(url "' + re.escape(url) + r'"\n +sha256 ")[0-9a-f]{64}"'
        result, count = re.subn(pattern, lambda m: m[1] + digest + '"', result)
        require(count == 1, f"Expected one formula URL for {platform}")
    require(version[0] != tag[1:] or result == original, "Released checksum changed")
    if original != result:
        path.write_text(result)
    print(f"{tool} verified at {tag}")


if __name__ == "__main__":
    if len(sys.argv) != 3:
        sys.exit("Usage: update-formula.sh TOOL vX.Y.Z")
    try:
        update(*sys.argv[1:])
    except (ValueError, subprocess.CalledProcessError) as error:
        sys.exit(str(error))
