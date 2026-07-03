# ai-curator

Curated personal Claude Code toolkit by [dev-hiyoon](https://github.com/dev-hiyoon).

Not a dump of everything I use — every skill, agent, and command here has passed a
per-asset verification checklist before landing:

1. **Discoverable** — the `description` says *when* to use it, verified with real trigger phrases
2. **Fires only when it should** — false-positive prompts recorded in `evals/trigger_evals.json`
3. **Actually improves results** — A/B checked (with skill vs. without) on the same scenario

Assets that don't pass yet live outside this repo until they do.

## Catalog

| Asset | Type | Status |
| --- | --- | --- |
| _(populating — assets are added one by one as they pass verification)_ | | |

## Structure

```
ai-curator/
├── .claude-plugin/
│   ├── plugin.json          # single-plugin manifest
│   └── marketplace.json     # marketplace listing (this repo is its own channel)
├── skills/                  # one folder = one skill (SKILL.md [+ references/ + evals/])
├── agents/                  # subagent definitions
├── commands/                # slash commands
├── templates/               # skill authoring template
└── scripts/                 # maintenance scripts (sanitize check, validation)
```

## Install

See [INSTALL.md](INSTALL.md).

## Principles

- **Redesigned, not copied** — assets started as personal workflow tools; each was rewritten
  from its essential flow, with environment-specific details moved to configuration.
- **Zero company/internal references** — enforced by `scripts/sanitize-check.sh` before every commit.
- **Marketplace-compatible from day one** — structure follows the Claude Code plugin spec.
