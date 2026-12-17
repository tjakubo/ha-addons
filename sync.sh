#!/usr/bin/env bash
# Copy an app's metadata from its source repo into this repository.
# Usage: ./sync.sh <path to the app folder in the source repo>
set -euo pipefail

src=${1:?usage: ./sync.sh <path to app folder in source repo>}
[[ -f "${src}/config.yaml" ]] || { echo "no config.yaml in ${src}" >&2; exit 1; }
app=$(basename "${src}")
dest=$(dirname "$0")/${app}

mkdir -p "${dest}"
for f in config.yaml DOCS.md README.md CHANGELOG.md apparmor.txt icon.png logo.png; do
    if [[ -f "${src}/${f}" ]]; then
        cp "${src}/${f}" "${dest}/${f}"
    else
        rm -f "${dest}/${f}"
    fi
done
rm -rf "${dest}/translations"
[[ -d "${src}/translations" ]] && cp -r "${src}/translations" "${dest}/translations"

grep -q '^image:' "${dest}/config.yaml" || { echo "warning: ${app}/config.yaml has no image:, HA would try to build it" >&2; }
echo "synced ${app} $(grep '^version:' "${dest}/config.yaml")"
