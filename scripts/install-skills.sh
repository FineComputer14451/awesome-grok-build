#!/usr/bin/env bash
set -euo pipefail

REPO_URL="${AWESOME_GROK_BUILD_REPO:-https://github.com/DominikTobureto/awesome-grok-build.git}"
CACHE_DIR="${AWESOME_GROK_BUILD_CACHE:-/tmp/awesome-grok-build}"

rm -rf "${CACHE_DIR}"
git clone --depth 1 "${REPO_URL}" "${CACHE_DIR}"
mkdir -p .grok
cp -R "${CACHE_DIR}/.grok/skills" .grok/
echo "Installed skills into .grok/skills from ${REPO_URL}"