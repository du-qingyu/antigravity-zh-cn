#!/usr/bin/env bash
set -euo pipefail

PLUGIN_NAME="antigravity-zh-cn"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SOURCE_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"
TARGET_DIR="${HOME}/.gemini/config/plugins/${PLUGIN_NAME}"

echo "Installing ${PLUGIN_NAME} to ${TARGET_DIR} ..."

rm -rf "${TARGET_DIR}"
mkdir -p "${TARGET_DIR}"

for item in plugin.json README.md LICENSE assets rules skills; do
  if [ -e "${SOURCE_ROOT}/${item}" ]; then
    cp -R "${SOURCE_ROOT}/${item}" "${TARGET_DIR}/${item}"
  fi
done

echo "Successfully installed Antigravity 简体中文助手 (${PLUGIN_NAME})!"
echo "Open Antigravity -> Customizations -> Installed to verify it is enabled."
