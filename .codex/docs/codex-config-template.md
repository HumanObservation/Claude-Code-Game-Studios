# Codex Config Guidance

Project-level Codex defaults live in `.codex/config.toml`. Keep repository-wide
settings there, and keep personal machine-specific preferences in your own Codex
user configuration outside the repository.

## Project Defaults

The committed project config should stay small and portable. Example:

```toml
sandbox_mode = "workspace-write"
```

## Local Preferences

Use your Codex user config for personal settings such as approval behavior, model
preferences, or machine-specific paths. Do not commit secrets, API keys, or
private machine paths to `.codex/config.toml`.

## Hook Configuration

Hooks are registered in `.codex/hooks.json` and implemented in `.codex/hooks/`.
When adding or changing hooks:

1. Keep commands repo-relative.
2. Prefer scripts under `.codex/hooks/`.
3. Make scripts fail gracefully when optional tools such as `jq` are missing.
4. Validate JSON with `python3 -m json.tool .codex/hooks.json`.
