# AI Coding Environment

A Zellij-based development environment with Claude AI, Lazygit, and Yazi integrated into a single workspace.

## Layout

```
┌─────────────────────────────────────────────────────────────┐
│ Tab Bar                                                     │
├─────────────────────────────────┬───────────────────────────┤
│                                 │                           │
│                                 │         Lazygit           │
│           Claude CLI            │         (Git TUI)         │
│           (60%)                 ├───────────────────────────┤
│                                 │                           │
│                                 │          Yazi             │
│                                 │      (File Manager)       │
├─────────────────────────────────┴───────────────────────────┤
│ Status Bar                                                  │
└─────────────────────────────────────────────────────────────┘
```

## Dependencies

- [Zellij](https://zellij.dev/) - Terminal workspace
- [Claude Code](https://github.com/anthropics/claude-code) - AI coding assistant
- [Lazygit](https://github.com/jesseduffield/lazygit) - Git TUI
- [Yazi](https://github.com/sxyazi/yazi) - Terminal file manager
- A modern terminal (Ghostty, Kitty, Alacritty, WezTerm, etc.)

## Installation

### Quick Install

```bash
git clone https://github.com/yourusername/ai-coding-environment.git
cd ai-coding-environment
chmod +x install.sh
./install.sh
```

### Manual Install

1. Copy config files:
```bash
cp config.kdl ~/.config/zellij/config.kdl
cp layouts/ai-coding.kdl ~/.config/zellij/layouts/
```

2. Copy desktop entry:
```bash
cp ai-coding.desktop ~/.local/share/applications/
```

## Usage

### From App Menu
Click "AI Coding Environment" in your application launcher.

### From Terminal
```bash
zellij --layout ai-coding
```

### Attach to Existing Session
```bash
zellij attach
```

## Keybindings

| Key | Mode | Action |
|-----|------|--------|
| `Ctrl+p` | Normal | Enter pane mode |
| `Ctrl+t` | Normal | Enter tab mode |
| `Ctrl+n` | Normal | Enter resize mode |
| `Ctrl+h` | Normal | Enter move mode |
| `Ctrl+o` | Normal | Enter session mode |
| `Ctrl+g` | Any | Lock/Unlock interface |
| `Ctrl+q` | Normal | Quit Zellij |
| `Alt+h/j/k/l` | Any | Navigate panes (vim-style) |
| `Alt+f` | Any | Toggle floating panes |

### Pane Mode (`Ctrl+p`)
| Key | Action |
|-----|--------|
| `h/j/k/l` | Move focus |
| `n` | New pane |
| `r` | New pane right |
| `d` | New pane down |
| `x` | Close pane |
| `f` | Toggle fullscreen |
| `w` | Toggle floating |

### Tab Mode (`Ctrl+t`)
| Key | Action |
|-----|--------|
| `n` | New tab |
| `h/l` | Previous/Next tab |
| `1-9` | Go to tab N |
| `r` | Rename tab |
| `x` | Close tab |

## Customization

### Change Pane Sizes

Edit `layouts/ai-coding.kdl`:
```kdl
pane size="70%" {  // Claude pane width
    ...
}
```

### Add More Tools

Add another pane to the layout:
```kdl
pane {
    name "Htop"
    command "htop"
}
```

### Change Default Directory

Add `cwd` to panes:
```kdl
pane {
    name "Claude"
    command "claude"
    cwd "/path/to/project"
}
```

## License

MIT
