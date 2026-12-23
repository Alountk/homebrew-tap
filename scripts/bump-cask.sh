#!/bin/sh
# Update a cask's version and sha256 to a GitHub release.
# Usage: bump-cask.sh <cask.rb> <owner/repo> [tag]   (tag defaults to the latest release)
# The asset is the release's *-macos-arm64.zip. Prints "unchanged" when already current.
# Needs: gh, shasum, sed. Downloads into a temp dir that is removed at the end.
set -eu
cask=${1:?usage: bump-cask.sh <cask.rb> <owner/repo> [tag]}
repo=${2:?usage: bump-cask.sh <cask.rb> <owner/repo> [tag]}
tag=${3:-$(gh release view -R "$repo" --json tagName -q .tagName)}
version=${tag#v}

current=$(sed -n 's/^  version "\(.*\)"$/\1/p' "$cask")
if [ "$current" = "$version" ]; then echo "unchanged ($version)"; exit 0; fi

asset=$(gh release view "$tag" -R "$repo" --json assets -q '.assets[].name' | grep -E 'macos-arm64\.zip$' | head -1 || true)
[ -n "$asset" ] || { echo "no *-macos-arm64.zip in $tag" >&2; exit 1; }
case "$asset" in *"-$version-macos-arm64.zip") ;; *) echo "asset $asset does not match version $version; url would break" >&2; exit 1 ;; esac

tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT
gh release download "$tag" -R "$repo" -p "$asset" -D "$tmp" >/dev/null
sha=$(shasum -a 256 "$tmp/$asset" | cut -d' ' -f1)

sed -i.bak -e "s/^  version \".*\"$/  version \"$version\"/" -e "s/^  sha256 \".*\"$/  sha256 \"$sha\"/" "$cask"
rm -f "$cask.bak"
echo "bumped $current -> $version ($sha)"
