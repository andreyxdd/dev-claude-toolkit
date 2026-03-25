# Asset Classification

Source inventory: `/Users/andreyxdd/Dev/freelance/flowwow/palisadnik/.claude`

## Shared Core (portable)

- `skills/**`
- `agents/code-reviewer.md`
- `security.md` (as template baseline)
- Workflow concepts from `.claude/README.md`

## Template-only (project-owned in consumers)

- `CLAUDE.md` -> `templates/CLAUDE.md.example`
- `security.md` -> `templates/security.md.example`
- `ralph.json` -> `templates/ralph.json.example`

## Profile-dependent

- `scripts/ralph-afk.sh`
  - Hard assumptions extracted to profile/env:
    - base branch (`main`)
    - labels (`prd`, `afk`, `hitl`, `needs-review`)
    - Claude invocation strategy (docker sandbox + agent mode)
    - PR base branch

## Deferred from v1

- No packaging via npm/pip (submodule distribution only).
- No multi-forge VCS abstraction beyond GitHub CLI integration.
