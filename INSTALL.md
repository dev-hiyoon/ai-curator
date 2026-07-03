# Install

## As a plugin (recommended)

Inside Claude Code:

```
/plugin marketplace add dev-hiyoon/ai-curator
/plugin install ai-curator@ai-curator
```

Update later with:

```
/plugin marketplace update ai-curator
```

## From a local clone (development)

```
git clone https://github.com/dev-hiyoon/ai-curator.git
```

Then inside Claude Code:

```
/plugin marketplace add /path/to/ai-curator
/plugin install ai-curator@ai-curator
```

## Requirements

Some assets shell out to optional external CLIs (noted in each SKILL.md).
Nothing is required for install; skills degrade gracefully or tell you what's missing.
