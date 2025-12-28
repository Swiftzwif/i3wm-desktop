#!/bin/bash
# i3WM Desktop Environment Installation Script

set -e

echo "🚀 Installing i3WM desktop environment..."

# Backup and install configs
for dir in i3 polybar alacritty rofi picom dunst; do
    if [ -d "$dir" ] && [ "$(ls -A $dir 2>/dev/null)" ]; then
        if [ -d "$HOME/.config/$dir" ]; then
            echo "📦 Backing up existing $dir config"
            mv "$HOME/.config/$dir" "$HOME/.config/${dir}.backup-$(date +%Y%m%d-%H%M%S)"
        fi

        mkdir -p "$HOME/.config/$dir"
        cp -r "$dir/"* "$HOME/.config/$dir/"
        echo "✅ Installed $dir configuration"
    fi
done

# Make scripts executable
chmod +x "$HOME/.config/i3/monitor_setup.sh" 2>/dev/null || true
chmod +x "$HOME/.config/polybar/launch.sh" 2>/dev/null || true
chmod +x "$HOME/.config/polybar/grouped_workspaces.py" 2>/dev/null || true

echo "✨ i3WM desktop environment installed!"
echo "📋 Log out and select i3 as your session, or restart i3 with: \$mod+Shift+r"
