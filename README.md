# solar-appearance

Switches macOS Dark/Light mode at the **exact** sunrise and sunset times for your location.

macOS Auto Appearance uses the sun's position (~8° below horizon), which results in switching **30–60 minutes late**. This tool uses the real astronomical sunset time instead.

## How it works

- Calculates sunrise/sunset locally using the [US Naval Observatory algorithm](https://edwilliams.org/sunrise_sunset_algorithm.htm); with no API calls needed, it works offline
- Installs a `launchd` agent with three triggers: **3:00 AM** (recalculates daily), **sunrise**, and **sunset**
- No polling, and zero dependencies beyond Python 3 (bundled with macOS)

## Install

```bash
git clone https://github.com/alberduris/solar-appearance.git
cd solar-appearance
bash install.sh
```

The installer auto-detects your location from Weather.app. If that fails, it will prompt you for coordinates.

## Usage

```
solar-appearance            # Recalculate times and update schedule
solar-appearance --auto     # Auto-detect location from Weather.app
solar-appearance --apply    # Apply Dark/Light based on current time
solar-appearance --status   # Show config, times, and schedule
```

```
$ solar-appearance --status
Location : 42.5063, 1.5218
Config   : ~/.config/solar-appearance/config.json
Sunrise  : 08:22
Sunset   : 18:10
Mode now : Dark
Log      : ~/.local/share/solar-appearance/log.txt
Schedule : 03:00, 08:22, 18:10
```

## Configuration

Location is stored in `~/.config/solar-appearance/config.json`:

```json
{
  "latitude": 42.51,
  "longitude": 1.52
}
```

Edit manually or run `solar-appearance --auto` to detect from Weather.app.

## Files

| Path | Purpose |
|---|---|
| `~/.local/bin/solar-appearance` | The script |
| `~/.config/solar-appearance/config.json` | Location config |
| `~/Library/LaunchAgents/com.user.solar-appearance.plist` | launchd agent |
| `~/.local/share/solar-appearance/log.txt` | Switch log |

## Uninstall

```bash
bash uninstall.sh
```

## Requirements

- macOS (tested on Sonoma/Sequoia)
- Python 3

## License

MIT
