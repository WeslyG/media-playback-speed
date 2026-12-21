#!/usr/bin/env bash
set -euo pipefail

root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
version="$(node -p 'require(process.argv[1]).version' "$root/extension/manifest.json")"
case "${1:-}" in
    chromium) suffix="" ;;
    firefox) suffix="firefox-" ;;
    *) echo "Expected chromium or firefox." >&2; exit 1 ;;
esac
shift
if [[ $# -gt 1 || ( $# -eq 1 && "$1" != "$version" ) ]]; then
    echo "Expected a tag version matching manifest version $version." >&2
    exit 1
fi

mkdir -p "$root/dist"
cd "$root/extension"
files=(*)
temporary="$(mktemp -d "$root/dist/.build.XXXXXX")"
trap 'rm -f -- "$temporary/extension.zip" "$temporary/manifest.json"; rmdir -- "$temporary"' EXIT
zip -q "$temporary/extension.zip" -- "${files[@]}"
if [[ -n $suffix ]]; then
    cd "$temporary"
    node "$root/scripts/firefox-manifest.mjs" > manifest.json
    zip -q extension.zip manifest.json
fi
mv -f -- "$temporary/extension.zip" "$root/dist/media-playback-speed-${suffix}$version.zip"
