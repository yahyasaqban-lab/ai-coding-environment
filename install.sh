#!/bin/bash
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ZELLIJ_CONFIG_DIR="${HOME}/.config/zellij"
ZELLIJ_LAYOUTS_DIR="${ZELLIJ_CONFIG_DIR}/layouts"
APPLICATIONS_DIR="${HOME}/.local/share/applications"

echo "AI Coding Environment Installer"
echo "================================"

check_dependencies() {
    local missing=()

    command -v zellij >/dev/null 2>&1 || missing+=("zellij")
    command -v claude >/dev/null 2>&1 || missing+=("claude (npm install -g @anthropic-ai/claude-code)")
    command -v lazygit >/dev/null 2>&1 || missing+=("lazygit")
    command -v yazi >/dev/null 2>&1 || missing+=("yazi")

    if [ ${#missing[@]} -ne 0 ]; then
        echo "Missing dependencies:"
        for dep in "${missing[@]}"; do
            echo "  - $dep"
        done
        echo ""
        read -p "Continue anyway? [y/N] " -n 1 -r
        echo
        if [[ ! $REPLY =~ ^[Yy]$ ]]; then
            exit 1
        fi
    else
        echo "All dependencies found."
    fi
}

install_config() {
    echo ""
    echo "Installing Zellij configuration..."

    mkdir -p "$ZELLIJ_CONFIG_DIR"
    mkdir -p "$ZELLIJ_LAYOUTS_DIR"

    if [ -f "$ZELLIJ_CONFIG_DIR/config.kdl" ]; then
        echo "Backing up existing config to config.kdl.bak"
        cp "$ZELLIJ_CONFIG_DIR/config.kdl" "$ZELLIJ_CONFIG_DIR/config.kdl.bak"
    fi

    cp "$SCRIPT_DIR/config.kdl" "$ZELLIJ_CONFIG_DIR/config.kdl"
    cp "$SCRIPT_DIR/layouts/ai-coding.kdl" "$ZELLIJ_LAYOUTS_DIR/ai-coding.kdl"

    echo "Zellij config installed."
}

install_desktop_entry() {
    echo ""
    echo "Installing desktop entry..."

    mkdir -p "$APPLICATIONS_DIR"

    # Detect terminal emulator
    TERMINAL=""
    if command -v ghostty >/dev/null 2>&1; then
        TERMINAL="ghostty -e"
    elif command -v kitty >/dev/null 2>&1; then
        TERMINAL="kitty -e"
    elif command -v alacritty >/dev/null 2>&1; then
        TERMINAL="alacritty -e"
    elif command -v wezterm >/dev/null 2>&1; then
        TERMINAL="wezterm start --"
    elif command -v gnome-terminal >/dev/null 2>&1; then
        TERMINAL="gnome-terminal --"
    else
        TERMINAL="x-terminal-emulator -e"
    fi

    cat > "$APPLICATIONS_DIR/ai-coding.desktop" << EOF
[Desktop Entry]
Name=AI Coding Environment
Comment=Launch Zellij with Claude, Lazygit, and Yazi
Exec=$TERMINAL zellij --layout ai-coding
Icon=utilities-terminal
Terminal=false
Type=Application
Categories=Development;Utility;
Keywords=claude;ai;coding;zellij;terminal;
StartupNotify=true
EOF

    chmod +x "$APPLICATIONS_DIR/ai-coding.desktop"
    update-desktop-database "$APPLICATIONS_DIR" 2>/dev/null || true

    echo "Desktop entry installed (using $TERMINAL)"
}

add_to_dock() {
    echo ""
    read -p "Add to GNOME dock? [y/N] " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        current=$(gsettings get org.gnome.shell favorite-apps 2>/dev/null) || return
        if [[ "$current" != *"ai-coding.desktop"* ]]; then
            new="${current%]*}, 'ai-coding.desktop']"
            gsettings set org.gnome.shell favorite-apps "$new"
            echo "Added to dock."
        else
            echo "Already in dock."
        fi
    fi
}

main() {
    check_dependencies
    install_config
    install_desktop_entry
    add_to_dock

    echo ""
    echo "Installation complete!"
    echo ""
    echo "Usage:"
    echo "  - Click 'AI Coding Environment' in your app menu"
    echo "  - Or run: zellij --layout ai-coding"
    echo ""
    echo "Keybindings:"
    echo "  Ctrl+p  - Pane mode"
    echo "  Ctrl+t  - Tab mode"
    echo "  Ctrl+n  - Resize mode"
    echo "  Ctrl+h  - Move mode"
    echo "  Ctrl+o  - Session mode"
    echo "  Ctrl+g  - Lock/Unlock"
    echo "  Alt+h/j/k/l - Navigate panes"
}

main "$@"
