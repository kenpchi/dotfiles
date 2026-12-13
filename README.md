# Dotfiles

Personal macOS development setup with Tokyo Night, Vim-style navigation, and a keyboard-first workflow.

## Stack

| Tool                               | Description                     |
| ---------------------------------- | ------------------------------- |
| [Neovim](./nvim/README.md)         | LazyVim, LSP, Blink.cmp, Snacks |
| [Kitty](./kitty/README.md)         | Terminal emulator               |
| [tmux](./tmux/)                    | Terminal sessions and panes     |
| [AeroSpace](./aerospace/README.md) | Tiling window manager           |
| [Starship](./starship/README.md)   | Shell prompt                    |
| [Zsh](./zsh/README.md)             | Shell, aliases, completion      |

## Tools

| Category    | Stack                                  |
| ----------- | -------------------------------------- |
| Navigation  | Snacks, Flash, Harpoon                 |
| Editing     | Blink.cmp, Treesitter, LSP             |
| Formatting  | Conform, Prettier                      |
| Testing     | Neotest                                |
| Development | Git, Docker, Kubernetes                |
| Languages   | TypeScript, Go, Python, Rust, SQL, PHP |
| CLI         | eza, bat, fzf                          |

## Appearance

- **Theme:** Tokyo Night
- **Font:** JetBrainsMono Nerd Font
- **Accent:** `#7aa2f7`

## Setup

Requirements: macOS, Homebrew, Git, and JetBrainsMono Nerd Font.

```bash
git clone git@github.com:kenpchi/dotfiles.git ~/.dotfiles
cd ~/.dotfiles
```

Install the main tools:

```bash
brew install neovim kitty tmux starship zsh eza bat fzf
```

Install AeroSpace separately.

## Configuration

| Source                           | Destination                          |
| -------------------------------- | ------------------------------------ |
| `nvim/`                          | `~/.config/nvim/`                    |
| `kitty/kitty.conf`               | `~/.config/kitty/kitty.conf`         |
| `aerospace/aerospace.toml`       | `~/.config/aerospace/aerospace.toml` |
| `starship/.config/starship.toml` | `~/.config/starship.toml`            |
| `zsh/.zshrc`                     | `~/.zshrc`                           |

Configuration files are linked manually. See each tool's README for shortcuts and settings.
