# Setup Requirements

This template requires a few tools for full Codex functionality. Hooks fail
gracefully if optional tools are missing; the workspace still opens, but some
validation checks may be skipped.

## Required

| Tool | Purpose | Install |
| ---- | ---- | ---- |
| **Codex** | Agent runtime for this workspace | Open this repository in Codex Desktop or your Codex CLI environment |
| **Git** | Version control, branch management | [git-scm.com](https://git-scm.com/) |

## Recommended

| Tool | Used By | Purpose | Install |
| ---- | ---- | ---- | ---- |
| **jq** | Hooks (7 of 12) | JSON parsing in commit/push/asset/agent hooks | See below |
| **Python 3** | Hooks (2 of 12) | JSON validation for data files | [python.org](https://www.python.org/) |
| **Bash** | All hooks | Shell script execution | Included with Git for Windows, native on macOS/Linux |

### Installing jq

**Windows** (any of these):
```
winget install jqlang.jq
choco install jq
scoop install jq
```

**macOS**:
```
brew install jq
```

**Linux**:
```
sudo apt install jq     # Debian/Ubuntu
sudo dnf install jq     # Fedora
sudo pacman -S jq       # Arch
```

## Platform Notes

### Windows
- Git for Windows includes **Git Bash**, which provides the `bash` command used
  by the Codex hooks in `.codex/hooks.json`.
- Ensure Git Bash is on your PATH.
- Hooks use `bash .codex/hooks/[name].sh`; if Bash is unavailable, Codex will
  still run, but hook validation will be skipped or fail gracefully.

### macOS / Linux
- Bash is available natively.
- Install `jq` via your package manager for full hook support.

## Verifying Your Setup

Run these commands to check prerequisites:

```bash
git --version          # Should show git version
bash --version         # Should show bash version
jq --version           # Optional
python3 --version      # Optional
```

## What Happens Without Optional Tools

| Missing Tool | Effect |
| ---- | ---- |
| **jq** | Commit validation, push protection, asset validation, and agent audit hooks skip JSON-aware checks. |
| **Python 3** | JSON data file validation in commit and asset hooks is skipped. |
| **Both** | Hooks still attempt to execute, but provide less validation. |
