#!/usr/bin/env bash
# The tests of th-tool.yml for this Mac, run on the owner's Mac when GitHub has no runner for it (core-utils#282).
#   scripts/local-test.sh <version> [--record]
# The formula is written as the workflow writes it (th-tool-formula.sh, from the checksums of the th-tool-native
# release). "brew install" of it would clash with the th-tool that the owner has from krm-demo/native, so this run
# leaves the owner's Homebrew alone and checks what brew would: the Ruby syntax of the formula, the URL of this Mac
# in the formula downloaded and compared with its sha256, the binary of the archive installed in a temporary bin,
# then the two assertions of the formula's "test do" and the version. With --record, a passed run writes its record
# on the branch local-tests (scripts/local-record.py), where the gate of the next run reads it. Nothing made here is
# published: the workflow writes the formula it commits.
set -euo pipefail
VERSION=${1:?usage: scripts/local-test.sh <version> [--record]}; RECORD=${2:-}
[[ "$VERSION" =~ ^[0-9]+(\.[0-9]+)+$ ]] || { echo "not a version: '$VERSION'" >&2; exit 1; }
[ "$(uname -s)" = Darwin ] || { echo "for the owner's Mac" >&2; exit 1; }
case "$(uname -m)" in arm64) target=macos-arm64 ;; x86_64) target=macos-x64 ;; *) echo "unknown Mac" >&2; exit 1 ;; esac
here=$(cd "$(dirname "$0")" && pwd)
work=$(mktemp -d); trap 'rm -rf "$work"' EXIT

gh release download "$VERSION" --repo krm-demo/th-tool-native --pattern "th-tool-$VERSION-checksums.txt" --dir "$work"
"$here/th-tool-formula.sh" "$VERSION" "$work/th-tool-$VERSION-checksums.txt" > "$work/th-tool.rb"
ruby -c "$work/th-tool.rb"

echo "== the URL and the sha256 of the formula for $target"
block=$(awk -v arch="$([ "$target" = macos-arm64 ] && echo on_arm || echo on_intel)" '
  /on_macos do/ {mac=1} /on_linux do/ {mac=0}
  mac && $1 == arch {inside=1; next}
  inside && $1 == "url" {gsub(/"/, "", $2); url=$2}
  inside && $1 == "sha256" {gsub(/"/, "", $2); sha=$2}
  inside && $1 == "end" {print url, sha; exit}' "$work/th-tool.rb")
read -r url sha <<< "$block"
[ -n "$url" ] && [ -n "$sha" ] || { echo "no url or sha256 for $target in the formula" >&2; exit 1; }
echo "$url $sha"
curl -fsSL -o "$work/archive.tar.gz" "$url"
got=$(shasum -a 256 "$work/archive.tar.gz" | cut -d' ' -f1)
[ "$got" = "$sha" ] || { echo "sha256 $got of the download is not $sha of the formula" >&2; exit 1; }

echo "== install (bin.install \"th-tool\") and test do"
mkdir -p "$work/unpacked" "$work/bin"
tar -xzf "$work/archive.tar.gz" -C "$work/unpacked"
src=$work/unpacked; set -- "$src"/*
[ $# -eq 1 ] && [ -d "$1" ] && src=$1   # brew goes into the only folder of an archive
install -m 0755 "$src/th-tool" "$work/bin/th-tool"
[ "$("$work/bin/th-tool" eval '1 + 2' | tr -d '[:space:]')" = 3 ] || { echo "th-tool eval '1 + 2' is not 3" >&2; exit 1; }
"$work/bin/th-tool" --version
"$work/bin/th-tool" --version | head -1 | grep -F "th-tool $VERSION"
echo "== passed: th-tool $VERSION ($target) on $(uname -s) $(uname -m)"

if [ "$RECORD" = --record ]; then
  cp "$work/archive.tar.gz" "$work/th-tool-$VERSION-$target.tar.gz"
  "$here/local-record.py" "$VERSION" "$work/th-tool-$VERSION-$target.tar.gz" "$work/th-tool.rb"
fi
