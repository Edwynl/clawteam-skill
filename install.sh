#!/bin/bash
# ClawTeam Skill Installation Script
# Usage: bash install.sh

set -e

SKILL_DIR="$HOME/.clawteam/skills/clawteam"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "Installing ClawTeam Skill to $SKILL_DIR..."

# Create directory if it doesn't exist
mkdir -p "$HOME/.clawteam/skills"

# Remove existing installation if present
if [ -d "$SKILL_DIR" ]; then
    echo "Removing existing installation..."
    rm -rf "$SKILL_DIR"
fi

# Create symlink or copy
if [ "$SCRIPT_DIR" != "$SKILL_DIR" ]; then
    echo "Creating symlink..."
    ln -s "$SCRIPT_DIR" "$SKILL_DIR"
fi

echo "Installation complete!"
echo ""
echo "Verify with:"
echo "  ls -la ~/.clawteam/skills/clawteam"
