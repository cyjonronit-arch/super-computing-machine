#!/bin/bash

# Design Playbook — Setup Script
# Installs the design playbook to your ~/.claude/ folder

set -e

PLAYBOOK_DIR="$(cd "$(dirname "$0")" && pwd)"
CLAUDE_DIR="$HOME/.claude"
BACKUP_DIR="$CLAUDE_DIR/backup-$(date +%Y%m%d-%H%M%S)"

echo ""
echo "  Design Playbook Installer"
echo "  ========================="
echo ""

# Check if Claude Code is available
if ! command -v claude &> /dev/null; then
    echo "  Note: Claude Code CLI not found. Install it first:"
    echo "  https://docs.anthropic.com/en/docs/claude-code"
    echo ""
fi

# Check for existing setup
if [ -d "$CLAUDE_DIR/agents" ] || [ -d "$CLAUDE_DIR/skills" ] || [ -d "$CLAUDE_DIR/rules" ]; then
    echo "  Existing Claude Code setup detected."
    echo ""
    read -p "  How would you like to proceed?
  [m] Merge (add playbook files alongside existing ones)
  [r] Replace (backup existing, install fresh)
  [c] Cancel
  > " choice

    case $choice in
        m|M)
            echo ""
            echo "  Merging..."
            ;;
        r|R)
            echo ""
            echo "  Backing up existing setup to $BACKUP_DIR..."
            mkdir -p "$BACKUP_DIR"
            [ -d "$CLAUDE_DIR/agents" ] && cp -r "$CLAUDE_DIR/agents" "$BACKUP_DIR/"
            [ -d "$CLAUDE_DIR/skills" ] && cp -r "$CLAUDE_DIR/skills" "$BACKUP_DIR/"
            [ -d "$CLAUDE_DIR/rules" ] && cp -r "$CLAUDE_DIR/rules" "$BACKUP_DIR/"
            [ -f "$CLAUDE_DIR/CLAUDE.md" ] && cp "$CLAUDE_DIR/CLAUDE.md" "$BACKUP_DIR/"
            [ -f "$CLAUDE_DIR/settings.json" ] && cp "$CLAUDE_DIR/settings.json" "$BACKUP_DIR/"
            [ -f "$CLAUDE_DIR/team-context.md" ] && cp "$CLAUDE_DIR/team-context.md" "$BACKUP_DIR/"
            echo "  Backup saved."
            ;;
        *)
            echo "  Cancelled."
            exit 0
            ;;
    esac
else
    echo "  No existing setup found. Installing fresh."
fi

echo ""

# Create directories
mkdir -p "$CLAUDE_DIR/agents"
mkdir -p "$CLAUDE_DIR/rules"
mkdir -p "$CLAUDE_DIR/templates"

# Copy skills (each skill is a directory)
for skill_dir in "$PLAYBOOK_DIR/.claude/skills"/*/; do
    skill_name=$(basename "$skill_dir")
    mkdir -p "$CLAUDE_DIR/skills/$skill_name"
    cp "$skill_dir/SKILL.md" "$CLAUDE_DIR/skills/$skill_name/SKILL.md"
    echo "  + Skill: $skill_name"
done

# Copy agents
for agent in "$PLAYBOOK_DIR/.claude/agents"/*.md; do
    agent_name=$(basename "$agent")
    cp "$agent" "$CLAUDE_DIR/agents/$agent_name"
    echo "  + Agent: ${agent_name%.md}"
done

# Copy rules
for rule in "$PLAYBOOK_DIR/.claude/rules"/*.md; do
    rule_name=$(basename "$rule")
    cp "$rule" "$CLAUDE_DIR/rules/$rule_name"
    echo "  + Rule: ${rule_name%.md}"
done

# Copy templates
for template in "$PLAYBOOK_DIR/.claude/templates"/*.md; do
    template_name=$(basename "$template")
    cp "$template" "$CLAUDE_DIR/templates/$template_name"
    echo "  + Template: ${template_name%.md}"
done

# Copy CLAUDE.md (only if not merging or doesn't exist)
if [ ! -f "$CLAUDE_DIR/CLAUDE.md" ] || [ "$choice" = "r" ] || [ "$choice" = "R" ]; then
    cp "$PLAYBOOK_DIR/.claude/CLAUDE.md" "$CLAUDE_DIR/CLAUDE.md"
    echo "  + CLAUDE.md"
fi

# Copy settings.json (only if not merging or doesn't exist)
if [ ! -f "$CLAUDE_DIR/settings.json" ] || [ "$choice" = "r" ] || [ "$choice" = "R" ]; then
    cp "$PLAYBOOK_DIR/.claude/settings.json" "$CLAUDE_DIR/settings.json"
    echo "  + settings.json"
fi

# Copy team-context.md (only if doesn't exist — never overwrite team config)
if [ ! -f "$CLAUDE_DIR/team-context.md" ]; then
    cp "$PLAYBOOK_DIR/.claude/team-context.md" "$CLAUDE_DIR/team-context.md"
    echo "  + team-context.md (customize this for your team)"
fi

# Copy hindsight.md (only if doesn't exist)
if [ ! -f "$CLAUDE_DIR/hindsight.md" ]; then
    cp "$PLAYBOOK_DIR/.claude/hindsight.md" "$CLAUDE_DIR/hindsight.md"
    echo "  + hindsight.md"
fi

echo ""
echo "  Done! Design Playbook installed."
echo ""
echo "  Next steps:"
echo "  1. Edit ~/.claude/team-context.md to describe your team"
echo "  2. Edit ~/.claude/rules/ to match your team's standards"
echo "  3. Start a new Claude Code session and try: /design-review"
echo ""
echo "  For project-level setup, run:"
echo "  cp ~/.claude/templates/design.md .claude/design.md"
echo ""
