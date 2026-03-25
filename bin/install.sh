#!/usr/bin/env bash

set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
PROJECT_ROOT="$(pwd)"
CLAUDE_DIR="${PROJECT_ROOT}/.claude"
OVERLAY_DIR="${CLAUDE_DIR}/overrides"
PROFILE_FILE="${OVERLAY_DIR}/profile.env"

mkdir -p "${CLAUDE_DIR}" "${OVERLAY_DIR}"

copy_if_missing() {
  local src="$1"
  local dst="$2"
  if [[ -f "${dst}" ]]; then
    echo "skip: ${dst} already exists"
    return 0
  fi
  cp "${src}" "${dst}"
  echo "create: ${dst}"
}

copy_if_missing "${ROOT_DIR}/templates/CLAUDE.md.example" "${CLAUDE_DIR}/CLAUDE.md"
copy_if_missing "${ROOT_DIR}/templates/security.md.example" "${CLAUDE_DIR}/security.md"
copy_if_missing "${ROOT_DIR}/templates/ralph.json.example" "${CLAUDE_DIR}/ralph.json"
copy_if_missing "${ROOT_DIR}/profiles/github-ralph.env.example" "${PROFILE_FILE}"

if [[ -f "${PROJECT_ROOT}/package.json" ]]; then
  echo "note: add script manually if needed -> \"ralph\": \".claude/shared-toolkit/scripts/ralph-afk.sh\""
fi

echo "Install complete."
echo "Project-owned files are in ${CLAUDE_DIR} and ${OVERLAY_DIR}."
