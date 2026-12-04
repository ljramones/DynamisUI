#!/usr/bin/env bash
set -euo pipefail
: "${MAVEN_REPOSITORY:?Expected an isolated Maven repository}"
scratch=$(mktemp -d)
trap 'rm -rf "$scratch"' EXIT
cd "$scratch"

install_bundle() {
    local slug=$1 tag=$2 directory=$3 sha=$4
    local archive="$directory-maven.zip"
    curl -fsSL --retry 3 -o "$archive" "https://github.com/$slug/releases/download/$tag/$archive"
    echo "$sha  $archive" | shasum -a 256 -c -
    unzip -q "$archive"
    cp -R "$directory/repository/." "$MAVEN_REPOSITORY/"
}

install_bundle ljramones/dynamis-parent v1.0.0 dynamis-parent-1.0.0 aa59dbece47f3cfc6355a8394d5295f3a96a9f95dde858fb4f503e001b824606
install_bundle ljramones/DynamisCore maven-1.0.0 dynamis-core-1.0.0 427f3e8d4a4adb637089de4dfa851701ba54cd9265f84851ed55fa51e5674702
install_bundle ljramones/DynamisDebug maven-1.0.0 dynamis-debug-1.0.0 4ff19c21be374aa1812be9a16187c89bf00cdfb01966d26b88ee32a6d3493acf
