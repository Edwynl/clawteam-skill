# Claude Code ClawTeam Skill

A comprehensive, production-ready Claude Code skill for multi-agent coordination using ClawTeam CLI.

---

## Original vs. Optimized Version

| Aspect | Original CLI Docs | This Optimized Skill |
|--------|------------------|---------------------|
| **Content** | Basic command list | Complete usage guide with examples |
| **Workflows** | Not provided | 6 detailed workflows with real scenarios |
| **Trigger Conditions** | None | Full description field for Claude Code auto-activation |
| **Error Prevention** | Scattered | Centralized "Important Notes" section |
| **Cross-Platform** | Bash only | + Windows batch scripts |
| **Installation** | Manual | One-click install.bat / install.sh |

### Compatibility Fixes Applied

| Issue | Original | Fixed |
|-------|----------|-------|
| **Windows tmux dependency** | Not mentioned | Added --backend subprocess fallback |
| **Fresh machine onboarding** | Missing | Added clawteam profile doctor claude step |
| **Profile vs Preset confusion** | Unclear | Explained: preset = template, profile = runtime config |
| **Worktree isolation pitfalls** | Not documented | Added context conflict checks before merge |
| **Message consumption** | Ambiguous | Explicit: receive is destructive, peek is not |
| **Headless environment** | Not covered | Added --log-only flag for gource in CI |
| **Claude Code permissions** | Not addressed | Documented --skip-permissions default |

---

## Typical Use Cases

### 1. Complex Multi-Agent Tasks
When a task is too large for one agent:
```
User: "Build me a complete SaaS platform"
-> Claude Code spawns architect + backend + frontend agents
-> Tasks created with dependency chains
-> Leader monitors via board
```

### 2. Parallel Feature Development
```
Backend team: API endpoints
Frontend team: UI components
QA team: Integration tests
```

### 3. Cross-Repository Coordination
```
context conflicts -> prevent merge conflicts
context inject -> share changes between worktrees
```

---

## Overview

This skill provides Claude Code with complete guidance for:
- Creating and managing multi-agent teams
- Task management with dependency chains
- Inter-agent messaging and communication
- Real-time monitoring dashboards
- Git worktree isolation for parallel development
- Runtime profiles for different AI providers

## Installation

### Option 1: From GitHub (Recommended)

```bash
git clone https://github.com/Edwynl/clawteam-skill.git ~/.clawteam/skills/clawteam
```

### Option 2: Download ZIP

1. Download the ZIP from GitHub releases
2. Extract to ~/.clawteam/skills/clawteam/

### Option 3: Via Claude Code CLI

```bash
npx skills add https://github.com/Edwynl/clawteam-skill -g -y
```

## Quick Start

```bash
# Install ClawTeam
pip install clawteam

# Set up your identity
export CLAWTEAM_AGENT_ID="leader-001"
export CLAWTEAM_AGENT_NAME="leader"
export CLAWTEAM_AGENT_TYPE="leader"

# Create a team
clawteam team spawn-team my-project -d "My project team" -n leader

# Create tasks
clawteam task create my-project "Design system" -o leader
clawteam task create my-project "Implement feature" -o developer

# Spawn worker agents
clawteam spawn --team my-project --agent-name developer --task "Implement the feature"

# Monitor progress
clawteam board show my-project
```

## File Structure

```
clawteam-skill/
├── SKILL.md                      # Main skill file
├── README.md                     # This file
├── install.sh                   # Linux/Mac installer
├── install.bat                   # Windows installer
├── references/
│   ├── cli-reference.md          # Complete CLI reference
│   └── workflows.md              # Common workflows
└── .git/
```

## Prerequisites

- Python 3.10+
- tmux (for default spawn) or use --backend subprocess on Windows
- A CLI coding agent (Claude Code, codex, gemini, etc.)
- Git repository (for worktree isolation)

## Documentation

- SKILL.md - Main skill file with quick reference
- references/cli-reference.md - Complete CLI reference
- references/workflows.md - Common workflows and patterns

## License

MIT
