# quickWidgets

A collection of modular [Quickshell](https://quickshell.out-of-focus.com/) widgets for Wayland compositors (built and used with [mangoWM](https://github.com/CheikhNaro/mangoWM) and [Noctalia](https://github.com/noctalia-dev/noctalia-shell) color synchronization).

This repository serves as a central directory for the three standalone Quickshell widgets that live under `$HOME/.config/quickshell/`.

## Included Widgets

| Widget | Repository | Description |
|---|---|---|
| **quickScreenShot** | [CheikhNaro/quickScreenShot](https://github.com/CheikhNaro/quickScreenShot) | Wayland screenshot & screen-capture overlay with region/window/screen selection, annotation support, and automatic Noctalia color sync. |
| **quickPaper** | [CheikhNaro/quickPaper](https://github.com/CheikhNaro/quickPaper) | Keyboard-driven slanted wallpaper carousel with parallel thumbnail caching, live `fzf` filtering, blur control, and Noctalia theme integration. Pairs with [CheikhNaro/Wallpapers](https://github.com/CheikhNaro/Wallpapers). |
| **quickSoundWave** | [CheikhNaro/quickSoundWave](https://github.com/CheikhNaro/quickSoundWave) | Audio-reactive bottom-pinned "mountain wave" spectrum visualizer powered by `cava` with live Noctalia palette synchronization. |

## Quick Install

You can install all three widgets into `$HOME/.config/quickshell/` using the provided helper script, or clone each repository individually.

```bash
git clone https://github.com/CheikhNaro/quickWidgets.git
cd quickWidgets
chmod +x install.sh
./install.sh
```

### Manual Installation

```bash
mkdir -p "$HOME/.config/quickshell"

# 1. quickScreenShot
git clone https://github.com/CheikhNaro/quickScreenShot.git "$HOME/.config/quickshell/quickScreenShot"

# 2. quickPaper
git clone https://github.com/CheikhNaro/quickPaper.git /tmp/quickPaper
/tmp/quickPaper/install.sh
rm -rf /tmp/quickPaper

# 3. quickSoundWave
git clone https://github.com/CheikhNaro/quickSoundWave.git "$HOME/.config/quickshell/quickSoundWave"
```

## Usage

- **quickScreenShot**:
  ```bash
  qs kill -c quickScreenShot 2>/dev/null || qs -c quickScreenShot -n
  ```
- **quickPaper**:
  ```bash
  qs ipc -c quickPaper call quickPaper toggle || qs -n -c quickPaper
  ```
- **quickSoundWave**:
  ```bash
  qs -d -p "$HOME/.config/quickshell/quickSoundWave"
  ```

See each project's repository for full dependency lists, keybinding examples, and configuration options.
