## My Config

Inspired from https://github.com/ThePrimeagen/dev

## Keybindings

### Leader Key: `<Space>`

### File Tree (nvim-tree)
| Key | Action |
|-----|--------|
| `<C-n>` | Toggle file tree |
| `<C-f>` | Focus file tree |

### Fuzzy Finding (fzf)
| Key | Action |
|-----|--------|
| `<C-p>` | Find files |
| `<C-S-p>` | Find Git files |
| `<C-b>` | Switch buffers |
| `<leader>f` | Grep search (rg) |

### Buffer Tabs (barbar.nvim)
| Key | Action |
|-----|--------|
| `<leader>l` | Next buffer |
| `<leader>h` | Previous buffer |
| `<leader>x` | Close buffer |
| `<leader>n` | Pick buffer by number |

### Quickfix
| Key | Action |
|-----|--------|
| `<C-j>` | Next quickfix item |
| `<C-k>` | Previous quickfix item |
| `<leader>o` | Open quickfix list |
| `<leader>z` | Close quickfix list |

### LSP
| Key | Action |
|-----|--------|
| `<F2>` | Rename symbol |
| `<leader>gd` | Go to definition |
| `<leader>gr` | Find references |
| `<leader>ss` | Signature help |
| `<C-.>` | Code action |
| `<leader>e` | Show diagnostic message |

### Movement
| Key | Action |
|-----|--------|
| `J` (visual) | Move selected lines down |
| `K` (visual) | Move selected lines up |

### Quick Commands
| Key | Action |
|-----|--------|
| `<C-q>` | Quit |
| `<C-S-q>` | Force quit |
| `<leader><CR>` | Reload config |

### Markdown
| Key | Action |
|-----|--------|
| `:MarkdownPreview` | Open live preview in browser |
| `:MarkdownPreviewStop` | Close preview |

### tmux (prefix: `C-b`)
| Key | Action |
|-----|--------|
| `<prefix> n` | Previous window (swapped) |
| `<prefix> p` | Next window (swapped) |
| `<prefix> h/j/k/l` | Move to pane left/down/up/right |
| `<prefix> H/J/K/L` | Resize pane (repeatable) |
| `<prefix> \|` / `<prefix> -` | Split side-by-side / top-bottom (current folder) |
| `<prefix> c` | New window (current folder) |
| `<prefix> r` | Reload config |
| Click window name | Jump to that window |
| Click session name (top line) | Switch to that session |
| Click `+` on sessions line | New session (asks for name) |
| Click `+` on windows line | New window (current folder) |
| `<prefix> $` | Rename session |
| `<prefix> ,` | Rename window |

## Installation

See [AGENT.md](AGENT.md) for setup instructions across macOS and Linux.
