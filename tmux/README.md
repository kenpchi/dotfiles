# tmux

A keyboard-driven terminal multiplexer for managing sessions, windows, and panes.

Configured for Kitty, Neovim, and a Vim-style workflow.

## Overview

| Component        | Configuration                 |
| ---------------- | ----------------------------- |
| Version          | tmux 3.8                      |
| Prefix           | `Ctrl + A`                    |
| Theme            | Dark with warm orange accents |
| Mouse            | Enabled                       |
| Window numbering | Starts at 1                   |
| Scrollback       | 50,000 lines                  |
| Copy mode        | Vi                            |
| Clipboard        | System clipboard              |
| True color       | Kitty RGB support             |
| Status bar       | Bottom                        |

## Keybindings

Prefix: `Ctrl + A`

### Sessions

| Shortcut     | Action           |
| ------------ | ---------------- |
| `Alt + S`    | Session picker   |
| `Alt + ,`    | Previous session |
| `Alt + .`    | Next session     |
| `Alt + Tab`  | Last session     |
| `Prefix + S` | Session picker   |
| `Prefix + W` | Window picker    |
| `Prefix + D` | Detach session   |

### Windows

| Shortcut       | Action                          |
| -------------- | ------------------------------- |
| `Prefix + C`   | New window in current directory |
| `Prefix + N`   | Next window                     |
| `Prefix + P`   | Previous window                 |
| `Prefix + Tab` | Last window                     |
| `Alt + H`      | Previous window                 |
| `Alt + L`      | Next window                     |
| `Prefix + 1–9` | Switch to window 1–9            |

### Panes

| Shortcut           | Action                 |
| ------------------ | ---------------------- |
| `Prefix + \|`      | Split left / right     |
| `Prefix + -`       | Split top / bottom     |
| `Alt + Arrow`      | Focus adjacent pane    |
| `Prefix + H/J/K/L` | Resize pane by 5 cells |
| `Prefix + Z`       | Toggle pane zoom       |
| `Prefix + Space`   | Next layout            |
| `Prefix + X`       | Close current pane     |

New windows and panes inherit the current working directory.

### Copy mode

| Shortcut     | Action                       |
| ------------ | ---------------------------- |
| `Prefix + [` | Enter copy mode              |
| `V`          | Start selection              |
| `Shift + V`  | Select line                  |
| `Ctrl + V`   | Toggle rectangular selection |
| `Y`          | Copy selection and exit      |
| `Q`          | Exit copy mode               |

Vi-style selection shortcuts apply inside copy mode.

Clipboard integration uses `pbcopy` on macOS and `wl-copy` when available on Linux.

### Configuration

| Shortcut     | Action                    |
| ------------ | ------------------------- |
| `Prefix + R` | Reload tmux configuration |
| `Prefix + ?` | List keybindings          |

## Session management

| Command                    | Action                    |
| -------------------------- | ------------------------- |
| `tmux`                     | Start tmux                |
| `tmux new -s dev`          | Create a named session    |
| `tmux ls`                  | List sessions             |
| `tmux attach -t dev`       | Attach to a session       |
| `tmux detach`              | Detach the current client |
| `tmux kill-session -t dev` | End a named session       |

## Appearance

A dark terminal theme with orange accents for the active window, pane borders, and status indicators.

| Element              | Color     |
| -------------------- | --------- |
| Status background    | `#121318` |
| Status foreground    | `#a7a9b6` |
| Accent               | `#e9a06e` |
| Active window text   | `#191a20` |
| Inactive window      | `#24252d` |
| Active pane border   | `#e9a06e` |
| Inactive pane border | `#333541` |

The status bar displays the current session, open windows, zoom indicator, active prefix indicator, and clock.

## Behavior

- Automatically rename windows based on their working directory.
- Renumber windows when others close.
- Keep sessions available when clients detach.
- Support mouse interaction and pane resizing.
- Pass focus events to terminal applications.
- Use a 10 ms escape delay.
- Disable activity alerts and bell notifications.

## Configuration

```text
tmux/
├── tmux.conf
└── README.md
```

Active configuration path: `~/.config/tmux/tmux.conf`.

Reload without restarting tmux:

```bash
tmux source-file ~/.config/tmux/tmux.conf
```

## Maintenance

| Command                | Action                  |
| ---------------------- | ----------------------- |
| `tmux -V`              | Show version            |
| `tmux list-sessions`   | List sessions           |
| `tmux list-windows`    | List windows            |
| `tmux list-keys`       | Show active keybindings |
| `tmux show-options -g` | Inspect global options  |

## Related configurations

- [Kitty](../kitty/README.md)
- [Neovim](../nvim/README.md)
- [Zsh](../zsh/README.md)
