#!/bin/bash
# Monitor setup script for i3
# Automatically detects and configures monitors

# Get list of connected monitors
MONITORS=$(xrandr --query | grep " connected" | cut -d" " -f1)
MONITOR_COUNT=$(echo "$MONITORS" | wc -l)

# Primary monitor (usually the first one)
PRIMARY=$(echo "$MONITORS" | head -n1)

if [ "$MONITOR_COUNT" -eq 1 ]; then
    # Single monitor setup
    xrandr --output "$PRIMARY" --primary --mode auto --pos 0x0 --rotate normal
else
    # Multi-monitor setup
    SECONDARY=$(echo "$MONITORS" | tail -n1)
    
    # Set primary monitor
    xrandr --output "$PRIMARY" --primary --mode auto --pos 0x0 --rotate normal
    
    # Set secondary monitor to the right of primary
    xrandr --output "$SECONDARY" --mode auto --right-of "$PRIMARY" --rotate normal
fi

# Set wallpaper after monitor setup
if [ -f ~/Pictures/Wallpapers/current_wallpaper.jpg ]; then
    feh --bg-fill ~/Pictures/Wallpapers/current_wallpaper.jpg
elif [ -f /usr/share/pixmaps/debian-logo.png ]; then
    feh --bg-fill /usr/share/pixmaps/debian-logo.png
fi