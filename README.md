# tmux-resurrect-claude

Tmux plugin that lets [tmux-resurrect](https://github.com/tmux-plugins/tmux-resurrect) save and restore [Claude Code](https://docs.anthropic.com/en/docs/claude-code) sessions.

Without this plugin, tmux-resurrect restarts `claude` from scratch in each pane. With it, each pane resumes its original conversation.

## How it works

When tmux-resurrect saves your session, this plugin's post-save hook:

1. Finds every pane running `claude`
2. Looks up the Claude Code session ID via `~/.claude/sessions/<pid>.json`
3. Rewrites the saved command from `claude <args>` to `claude --resume <sessionId> <args>`

On restore, tmux-resurrect replays the rewritten command and Claude Code picks up the conversation.

## Requirements

- [tmux-resurrect](https://github.com/tmux-plugins/tmux-resurrect)
- [Claude Code](https://docs.anthropic.com/en/docs/claude-code)
- `python3` (for reading JSON session files)
- Bash 4+ (for associative arrays)

## Install

### With [tpm](https://github.com/tmux-plugins/tpm)

Add to `~/.tmux.conf` **after** tmux-resurrect:

```tmux
set -g @plugin 'tmux-plugins/tmux-resurrect'
set -g @plugin 'benng/tmux-resurrect-claude'   # <- add this

# optional: also restore non-shell programs
set -g @resurrect-processes ':all:'
```

Then press `prefix + I` to install.

### Manual

```bash
git clone https://github.com/benng/tmux-resurrect-claude ~/.tmux/plugins/tmux-resurrect-claude
```

Add to `~/.tmux.conf` **after** tmux-resurrect:

```tmux
run-shell ~/.tmux/plugins/tmux-resurrect-claude/resurrect-claude.tmux
```

Reload: `tmux source-file ~/.tmux.conf`

## Usage

No extra commands needed. Just use tmux-resurrect as usual:

- `prefix + Ctrl-s` — save (claude session IDs are captured automatically)
- `prefix + Ctrl-r` — restore (claude sessions resume via `--resume`)

Works with [tmux-continuum](https://github.com/tmux-plugins/tmux-continuum) for automatic saves.

## Notes

- Handles both shell-wrapped panes (`bash` -> `claude`) and direct panes (`new-window 'claude ...'`)
- Only modifies panes where it can find a valid session ID; other panes are left untouched
- The `--resume` flag loads the conversation history — Claude sees the full prior context

## License

MIT
