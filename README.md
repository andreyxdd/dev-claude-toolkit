# dev-claude-toolkit

Versioned, reusable toolkit for AI-assisted software development: Claude/Cursor skills, agents, prompts, and automation scripts for multi-repository use.

## What This Repository Contains

- `skills/` reusable Claude skills
- `agents/` reusable agent definitions
- `scripts/` reusable automation scripts
- `templates/` project-owned config templates generated into consumer repos
- `profiles/` default profile examples for workflow/runtime behavior
- `bin/` bootstrap and update scripts for consumers

## Support Matrix

- Bash: `>=4.0`
- Git: `>=2.35`
- GitHub CLI (`gh`): `>=2.0`
- `jq`: required by `scripts/ralph-afk.sh`

Optional:

- Docker sandbox runtime for local Claude invocation
- Node/pnpm only if your project commands require it

## Consumption Model (Pinned Submodule)

Consumer repos should add this toolkit as a git submodule pinned to a tag or commit:

```bash
git submodule add <toolkit-repo-url> .claude/shared-toolkit
git submodule update --init --recursive
```

Then bootstrap local project-owned files:

```bash
bash .claude/shared-toolkit/bin/install.sh
```

This creates local files under `.claude/` without mutating submodule assets.

## Local Ownership vs Shared Ownership

Shared (immutable in consumer repos):

- `.claude/shared-toolkit/**`

Project-owned (safe to edit per repo):

- `.claude/CLAUDE.md`
- `.claude/security.md`
- `.claude/ralph.json`
- `.claude/overrides/profile.env`

Rule: never edit files inside `.claude/shared-toolkit` from a consumer project.

## Upgrade Flow

1. Update submodule ref to a newer tag/commit.
2. Run:
   - `bash .claude/shared-toolkit/bin/update.sh`
3. Review diff in local project-owned files.
4. Run your project checks.
5. Commit submodule pointer bump and local file updates.

## Rollback

From consumer repo:

```bash
git checkout <previous-ref> -- .claude/shared-toolkit
git submodule update --init --recursive
bash .claude/shared-toolkit/bin/update.sh
```

## Default Profile Contract

`scripts/ralph-afk.sh` reads workflow assumptions from env/profile values instead of hardcoded labels and branches.

Primary vars:

- `RALPH_BASE_BRANCH` (default `main`)
- `RALPH_PRD_LABEL_PREFIX` (default `prd`)
- `RALPH_AFK_LABEL` (default `afk`)
- `RALPH_HITL_LABEL` (default `hitl`)
- `RALPH_NEEDS_REVIEW_LABEL` (default `needs-review`)
- `RALPH_IMPLEMENT_CMD`
- `RALPH_IMPLEMENT_PR_CMD`
- `RALPH_REVIEW_CMD`
- `RALPH_FIX_PR_CMD`

See `profiles/github-ralph.env.example`.

## Release Policy

- Strict SemVer tags.
- All user-visible behavior changes documented in `CHANGELOG.md`.
- Script interface/env contract changes are breaking changes.
