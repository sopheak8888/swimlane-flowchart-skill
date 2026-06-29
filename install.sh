#\!/usr/bin/env bash
# Install the swimlane-flowchart skill into every supported AI agent found on this machine.
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILL="$ROOT/skill/SKILL.md"
AGENTS="$ROOT/AGENTS.md"

link() { ln -sf "$1" "$2" && echo "  linked $2"; }

# Claude Code (global skills dir)
if [ -d "$HOME/.claude" ]; then
  mkdir -p "$HOME/.claude/skills/swimlane-flowchart"
  link "$SKILL" "$HOME/.claude/skills/swimlane-flowchart/SKILL.md"
  echo "Claude Code: installed."
fi

# Gemini CLI (global context)
if [ -d "$HOME/.gemini" ]; then
  link "$AGENTS" "$HOME/.gemini/AGENTS.md"
  echo "Gemini CLI: installed (linked AGENTS.md)."
fi

# Codex CLI (global config dir uses AGENTS.md in projects; drop a copy in ~/.codex if present)
if [ -d "$HOME/.codex" ]; then
  link "$AGENTS" "$HOME/.codex/AGENTS.md"
  echo "Codex: installed (linked AGENTS.md)."
fi

# OpenCode (reads AGENTS.md; global rules in ~/.config/opencode)
if [ -d "$HOME/.config/opencode" ]; then
  link "$AGENTS" "$HOME/.config/opencode/AGENTS.md"
  echo "OpenCode: installed (linked AGENTS.md)."
fi

# Antigravity (reads AGENTS.md / global rules in ~/.antigravity)
if [ -d "$HOME/.antigravity" ]; then
  link "$AGENTS" "$HOME/.antigravity/AGENTS.md"
  echo "Antigravity: installed (linked AGENTS.md)."
fi

echo "Done. For per-project use, symlink AGENTS.md into the project you work in."
