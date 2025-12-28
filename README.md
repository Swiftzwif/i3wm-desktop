# i3WM Desktop Environment

Jay's complete i3 window manager desktop configuration with Polybar, Alacritty, Rofi, and more.

## Components

- **i3-gaps** - Tiling window manager with gaps between windows
- **Polybar** - Highly customizable status bar with Python scripts
- **Alacritty** - GPU-accelerated terminal emulator
- **Rofi** - Application launcher and window switcher
- **Picom** - Compositor for transparency and visual effects
- **Dunst** - Lightweight notification daemon

## Features

- Dual monitor support with automatic setup
- Grouped workspace indicators in Polybar
- Custom keybindings optimized for productivity
- Beautiful gaps and border configuration
- Terminal with GPU acceleration
- Fast application launcher with search
- Notification system with customizable appearance

## Screenshots

![Desktop Environment](https://via.placeholder.com/800x450?text=Add+your+screenshot)

## Quick Install

```bash
git clone https://github.com/Swiftzwif/i3wm-desktop.git ~/.dotfiles/i3wm
cd ~/.dotfiles/i3wm
chmod +x install.sh
./install.sh
```

## Prerequisites

### Ubuntu/Debian

```bash
# Install i3-gaps
sudo add-apt-repository ppa:regolith-linux/release
sudo apt update
sudo apt install i3-gaps

# Install other components
sudo apt install polybar alacritty rofi picom dunst nitrogen feh

# Optional: Install fonts
sudo apt install fonts-font-awesome fonts-noto-color-emoji
```

## Manual Install

```bash
# Clone repository
git clone https://github.com/Swiftzwif/i3wm-desktop.git ~/i3wm-desktop
cd ~/i3wm-desktop

# Copy configurations manually
cp -r i3/* ~/.config/i3/
cp -r polybar/* ~/.config/polybar/
cp -r alacritty/* ~/.config/alacritty/
cp -r rofi/* ~/.config/rofi/
cp -r picom/* ~/.config/picom/
cp -r dunst/* ~/.config/dunst/

# Make scripts executable
chmod +x ~/.config/i3/monitor_setup.sh
chmod +x ~/.config/polybar/launch.sh
chmod +x ~/.config/polybar/grouped_workspaces.py
```

## Configuration Structure

```
i3wm-desktop/
├── i3/
│   ├── config                    # Main i3 configuration
│   └── monitor_setup.sh         # Dual monitor setup script
├── polybar/
│   ├── config.ini               # Polybar configuration
│   ├── launch.sh                # Polybar launch script
│   └── grouped_workspaces.py    # Workspace grouping script
├── alacritty/
│   ├── alacritty.toml           # New TOML config format
│   └── alacritty.yml            # Legacy YAML config
├── rofi/
│   └── config.rasi              # Rofi configuration
├── picom/
│   └── picom.conf               # Compositor configuration
├── dunst/
│   └── dunstrc                  # Notification daemon config
├── install.sh                   # Automated installation
└── README.md                    # This file
```

## Key Bindings

### Window Management

- `Mod+Enter` - Open terminal (Alacritty)
- `Mod+Shift+q` - Close focused window
- `Mod+d` - Application launcher (Rofi)
- `Mod+Shift+d` - Window switcher (Rofi)

### Navigation

- `Mod+h/j/k/l` - Focus left/down/up/right
- `Mod+Shift+h/j/k/l` - Move window left/down/up/right
- `Mod+1-9` - Switch to workspace 1-9
- `Mod+Shift+1-9` - Move window to workspace 1-9

### Layouts

- `Mod+s` - Stacking layout
- `Mod+w` - Tabbed layout
- `Mod+e` - Toggle split layout
- `Mod+f` - Toggle fullscreen
- `Mod+Shift+Space` - Toggle floating

### System

- `Mod+Shift+c` - Reload i3 configuration
- `Mod+Shift+r` - Restart i3
- `Mod+Shift+e` - Exit i3

*Note: `Mod` is typically the Super/Windows key*

## Polybar Modules

### Left Side
- Workspace indicators with grouping
- Active window title

### Center
- Date and time

### Right Side
- Volume control
- CPU usage
- Memory usage
- Network status
- Battery (laptop only)

## Customization

### Change i3 Mod Key

Edit `i3/config`:

```
# Change from Super (Mod4) to Alt (Mod1)
set $mod Mod1
```

### Modify Polybar

Edit `polybar/config.ini` to:
- Change colors
- Add/remove modules
- Adjust bar height/position
- Configure fonts

### Alacritty Theme

Edit `alacritty/alacritty.toml`:

```toml
[colors.primary]
background = '#1e1e1e'
foreground = '#d4d4d4'
```

### Rofi Theme

```bash
# List available themes
rofi-theme-selector

# Or edit rofi/config.rasi
```

## Dual Monitor Setup

The included `monitor_setup.sh` script automatically configures dual monitors:

```bash
# Auto-detect and configure monitors
~/.config/i3/monitor_setup.sh

# Or add to i3 config for automatic setup:
exec_always --no-startup-id ~/.config/i3/monitor_setup.sh
```

## Workspace Organization

Workspaces are organized by purpose:

1. **1-3** - Development (terminals, editors)
2. **4-6** - Browsers and communication
3. **7-9** - Media and utilities

Polybar groups workspaces and highlights active ones.

## Autostart Applications

Add to `i3/config`:

```
exec_always --no-startup-id polybar-launch.sh
exec_always --no-startup-id picom --config ~/.config/picom/picom.conf
exec --no-startup-id dunst
exec --no-startup-id nitrogen --restore
exec --no-startup-id nm-applet
```

## Fonts

For best appearance, install:

```bash
# Nerd Fonts for icons
mkdir -p ~/.local/share/fonts
cd ~/.local/share/fonts
wget https://github.com/ryanoasis/nerd-fonts/releases/download/v3.0.2/JetBrainsMono.zip
unzip JetBrainsMono.zip
fc-cache -fv

# Additional fonts
sudo apt install fonts-font-awesome fonts-noto-color-emoji
```

Configure fonts in:
- `i3/config` - Window title bar font
- `polybar/config.ini` - Bar font
- `alacritty/alacritty.toml` - Terminal font

## Wallpaper

Set wallpaper with nitrogen:

```bash
nitrogen ~/Pictures/Wallpapers
# Click wallpaper and select "Apply"

# Save for next session (already in i3 config)
nitrogen --restore
```

## Troubleshooting

### Polybar not starting

```bash
# Kill existing instances
killall polybar

# Launch manually
~/.config/polybar/launch.sh

# Check logs
tail -f /tmp/polybar*.log
```

### i3 configuration errors

```bash
# Check config syntax
i3 -C

# View error log
cat ~/.config/i3/i3log-*.log
```

### Alacritty not using config

```bash
# Verify config location
ls -la ~/.config/alacritty/

# Test with different config
alacritty --config-file ~/.config/alacritty/alacritty.toml
```

### Gaps not working

Ensure you have `i3-gaps` installed, not regular `i3`:

```bash
i3 --version
# Should show "i3-gaps"
```

## Performance Tips

1. **Disable animations** if running on low-end hardware
   - Edit `picom/picom.conf` and reduce transition settings

2. **Reduce Polybar modules** for better CPU usage
   - Comment out unused modules in `polybar/config.ini`

3. **Optimize Alacritty** for better rendering
   - Already configured with GPU acceleration

## Additional Resources

- [i3 User's Guide](https://i3wm.org/docs/userguide.html)
- [Polybar Wiki](https://github.com/polybar/polybar/wiki)
- [Alacritty Documentation](https://alacritty.org/config-alacritty.html)
- [Rofi Configuration](https://github.com/davatorium/rofi)

## License

Personal desktop environment configuration - free to use and modify.

## Credits

- [i3-gaps](https://github.com/Airblader/i3)
- [Polybar](https://github.com/polybar/polybar)
- [Alacritty](https://github.com/alacritty/alacritty)
- [Rofi](https://github.com/davatorium/rofi)
- [Picom](https://github.com/yshui/picom)
- [Dunst](https://github.com/dunst-project/dunst)
