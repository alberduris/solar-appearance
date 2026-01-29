#!/bin/bash
set -e

PLIST_LABEL="com.user.solar-appearance"
PLIST_PATH="$HOME/Library/LaunchAgents/$PLIST_LABEL.plist"
SCRIPT_PATH="$HOME/.local/bin/solar-appearance"
CONFIG_DIR="$HOME/.config/solar-appearance"
DATA_DIR="$HOME/.local/share/solar-appearance"

echo "Uninstalling solar-appearance..."

# Unload agent
if [ -f "$PLIST_PATH" ]; then
    launchctl bootout "gui/$(id -u)" "$PLIST_PATH" 2>/dev/null || true
    rm "$PLIST_PATH"
    echo "  Removed LaunchAgent"
fi

# Remove script
if [ -f "$SCRIPT_PATH" ]; then
    rm "$SCRIPT_PATH"
    echo "  Removed script"
fi

# Remove config and data
if [ -d "$CONFIG_DIR" ]; then
    rm -rf "$CONFIG_DIR"
    echo "  Removed config"
fi
if [ -d "$DATA_DIR" ]; then
    rm -rf "$DATA_DIR"
    echo "  Removed logs"
fi

echo "Done."
