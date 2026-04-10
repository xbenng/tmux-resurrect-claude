#!/usr/bin/env bash
# tmux-resurrect-claude — tmux plugin entry point
# Hooks into tmux-resurrect to save and restore Claude Code sessions.

CURRENT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"

# Wire up the post-save-layout hook so every resurrect save
# rewrites claude commands with --resume <sessionId>.
tmux set-option -g @resurrect-hook-post-save-layout "$CURRENT_DIR/scripts/save-hook.sh"
