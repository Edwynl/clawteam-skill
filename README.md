# Claude Code ClawTeam Skill

A comprehensive Claude Code skill for multi-agent coordination using ClawTeam CLI.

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
# Clone the repository
git clone https://github.com/YOUR_USERNAME/clawteam-skill.git ~/.clawteam/skills/clawteam

# Or create a symlink
ln -s /path/to/clawteam-skill ~/.clawteam/skills/clawteam
```

### Option 2: Download ZIP

1. Download the ZIP from GitHub releases
2. Extract to `~/.clawteam/skills/clawteam/`

### Option 3: Via Claude Code CLI

```bash
npx skills add path/to/clawteam-skill -g -y
```

## Usage

The skill activates automatically when you:
- Ask to "create a team", "spawn agents", "assign tasks"
- Mention "clawteam", "multi-agent coordination"
- Need to coordinate multiple agents for complex tasks

### Quick Start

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
├── SKILL.md                      # Main skill file (auto-loaded by Claude Code)
├── README.md                     # This file
├── references/
│   ├── cli-reference.md          # Complete CLI command reference
│   └── workflows.md              # Common multi-agent workflows
└── .git/                         # Git repository
```

## Prerequisites

- Python 3.10+
- `tmux` (for default spawn backend)
- A CLI coding agent (Claude Code, codex, gemini, etc.)
- Git repository (for worktree isolation features)

## Key Features

| Feature | Description |
|---------|-------------|
| **Team Management** | Create teams, spawn agents, manage lifecycle |
| **Task Board** | Kanban-style task management with dependencies |
| **Inbox Messaging** | Point-to-point and broadcast messaging |
| **Runtime Profiles** | Configurable AI provider settings |
| **Git Integration** | Worktree isolation and context injection |
| **Monitoring** | Live dashboards and activity visualization |

## Documentation

- [SKILL.md](SKILL.md) - Main skill file with quick reference
- [references/cli-reference.md](references/cli-reference.md) - Complete CLI reference
- [references/workflows.md](references/workflows.md) - Common workflows and patterns

## License

MIT

## Contributing

Contributions welcome! Please open issues or pull requests.
