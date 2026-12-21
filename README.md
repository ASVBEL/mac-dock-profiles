# mac-dock-profiles

A lightweight macOS CLI utility to save, switch, and safely restore **Dock, Finder, and Desktop** workspace profiles with automatic backups.

## Features
- **Built-in Presets**:
  - `minimal` — auto-hidden compact Dock, hidden Desktop clutter, list-view Finder
  - `dev` — instant Dock reveal on the left, hidden files & extensions visible, Finder path & status bars
  - `focus` — distraction-free Desktop and Dock without recent apps
  - `default` — restore standard macOS stock defaults
- **Custom Profiles**: Snapshot your own macOS settings with `save <name>`
- **Safe by Default**: Automatic timestamped backup before every `apply`, one-command `restore`, and `--dry-run` preview
- **Zero Dependencies**: Standard Python 3 + native macOS `defaults`

## Install
```bash
git clone https://github.com/ASVBEL/mac-dock-profiles.git
cd mac-dock-profiles
./install.sh
```

## Usage
```bash
# List built-in presets
mac-dock-profiles presets

# Preview commands without changing anything
mac-dock-profiles apply dev --dry-run

# Apply a preset (automatically backs up current settings first)
mac-dock-profiles apply dev

# Save your current setup as a custom profile
mac-dock-profiles save work -d "My dual-monitor setup"

# Roll back to your previous settings
mac-dock-profiles restore
```

## Uninstall
```bash
./uninstall.sh
```

## License
MIT
