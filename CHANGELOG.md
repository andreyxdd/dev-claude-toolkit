# Changelog

All notable changes to this project are documented in this file.

The format is based on Keep a Changelog, and this project follows Semantic Versioning.

## [0.1.0] - 2026-03-25

### Added

- Initial toolkit structure: `skills`, `agents`, `scripts`, `templates`, `profiles`, `bin`.
- Reusable skills and `code-reviewer` agent ported from source project.
- Profile-aware `scripts/ralph-afk.sh` with env-driven workflow behavior.
- Consumer bootstrap and update scripts: `bin/install.sh`, `bin/update.sh`.
- Templates for project-owned configs:
  - `templates/CLAUDE.md.example`
  - `templates/security.md.example`
  - `templates/ralph.json.example`
- Default profile example: `profiles/github-ralph.env.example`.
- Consumer docs for submodule pinning, upgrades, and rollback in `README.md`.
