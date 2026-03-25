#!/usr/bin/env bash

set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
PROJECT_ROOT="$(pwd)"
CLAUDE_DIR="${PROJECT_ROOT}/.claude"
OVERLAY_DIR="${CLAUDE_DIR}/overrides"
PROFILE_FILE="${OVERLAY_DIR}/profile.env"

mkdir -p "${CLAUDE_DIR}" "${OVERLAY_DIR}"

refresh_template_if_unmodified() {
  local src="$1"
  local dst="$2"
  if [[ ! -f "${dst}" ]]; then
    cp "${src}" "${dst}"
    echo "create: ${dst}"
    return 0
  fi
  echo "keep: ${dst} (project-owned)"
}

refresh_template_if_unmodified "${ROOT_DIR}/templates/CLAUDE.md.example" "${CLAUDE_DIR}/CLAUDE.md"
refresh_template_if_unmodified "${ROOT_DIR}/templates/security.md.example" "${CLAUDE_DIR}/security.md"
refresh_template_if_unmodified "${ROOT_DIR}/templates/ralph.json.example" "${CLAUDE_DIR}/ralph.json"

if [[ ! -f "${PROFILE_FILE}" ]]; then
  cp "${ROOT_DIR}/profiles/github-ralph.env.example" "${PROFILE_FILE}"
  echo "create: ${PROFILE_FILE}"
else
  echo "keep: ${PROFILE_FILE} (project-owned)"
fi

echo "Update complete."
echo "Review local changes before committing."
