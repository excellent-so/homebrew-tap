#!/usr/bin/env bash
# Updates Casks/excellent.rb to the newest release in the update feed. Changes nothing when it is already current.
set -euo pipefail
cd "$(dirname "$0")"
site="https://www.excellent.so"
cask="Casks/excellent.rb"

version="$(curl -fsSL "$site/mac/appcast.xml" | grep -oE '<sparkle:shortVersionString>[0-9]+\.[0-9]+\.[0-9]+<' | grep -oE '[0-9]+\.[0-9]+\.[0-9]+' | sort -t. -k1,1n -k2,2n -k3,3n | tail -1)"
[ -n "$version" ] || { echo "No version in the update feed" >&2; exit 1; }
current="$(sed -nE 's/^  version "([^"]+)"$/\1/p' "$cask")"
if [ "$version" = "$current" ]; then echo "Already at $version"; exit 0; fi

file="$(mktemp)"
trap 'rm -f "$file" "$file.sums"' EXIT
curl -fsSL -A "ExcellentLaunchQA/1.0 (homebrew-tap)" -o "$file" "$site/download/mac/Excellent-$version.dmg"
if command -v sha256sum >/dev/null; then sum="$(sha256sum "$file" | cut -d' ' -f1)"; else sum="$(shasum -a 256 "$file" | cut -d' ' -f1)"; fi
curl -fsSL -o "$file.sums" "$site/download/mac/SHA256SUMS"
grep -qxF "$sum  Excellent-$version.dmg" "$file.sums" || { echo "The checksum of $version is not the published one" >&2; exit 1; }

sed -i.bak -E "s/^  version \"[^\"]+\"/  version \"$version\"/; s/^  sha256 \"[0-9a-f]{64}\"/  sha256 \"$sum\"/" "$cask"
rm -f "$cask.bak"
echo "Updated $current to $version"
