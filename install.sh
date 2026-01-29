#!/bin/bash
set -e

INSTALL_DIR="$HOME/.local/bin"
PLIST_LABEL="com.user.solar-appearance"
PLIST_PATH="$HOME/Library/LaunchAgents/$PLIST_LABEL.plist"
SCRIPT_PATH="$INSTALL_DIR/solar-appearance"

echo "Installing solar-appearance..."

# Copy script
mkdir -p "$INSTALL_DIR"
cp solar-appearance "$SCRIPT_PATH"
chmod +x "$SCRIPT_PATH"

# Auto-detect location or prompt
echo ""
if python3 "$SCRIPT_PATH" --auto 2>/dev/null; then
    echo ""
else
    echo "Could not auto-detect location from Weather.app."
    echo "Open Weather.app once, or set manually:"
    echo ""
    read -p "  Latitude:  " lat
    read -p "  Longitude: " lon
    mkdir -p "$HOME/.config/solar-appearance"
    echo "{\"latitude\": $lat, \"longitude\": $lon}" > "$HOME/.config/solar-appearance/config.json"
    echo "Saved to ~/.config/solar-appearance/config.json"
fi

# Schedule
python3 "$SCRIPT_PATH"

echo ""
python3 "$SCRIPT_PATH" --status
echo ""
echo "Done. solar-appearance is now running."
