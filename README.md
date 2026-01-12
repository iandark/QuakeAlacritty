# QuakeAlacritty

![macOS](https://img.shields.io/badge/macOS-Big%20Sur%20%2B-blue)
![AppKit](https://img.shields.io/badge/AppKit-native-lightgrey)
![Universal](https://img.shields.io/badge/Universal-arm64%20%7C%20x86__64-success)
![License](https://img.shields.io/badge/License-MIT-green)
![CI](https://github.com/iandark/QuakeAlacritty/actions/workflows/release.yml/badge.svg)

A **minimal, quake-style terminal toggle** for **Alacritty** on macOS.

This project provides a tiny background application that toggles an Alacritty window from the top of the screen using a global shortcut, inspired by classic Quake/Guake terminals.

---

## Why QuakeAlacritty?

- Built **exclusively for Alacritty**
- Native **AppKit** implementation (no SwiftUI)
- Extremely low memory and CPU usage
- No menus, no UI, no tray, no distractions
- Designed to stay invisible and fast

---

## Features

- Global shortcut: **Ctrl + `**
- Toggle behavior (show / hide)
- Silent background execution
- Universal binary (Apple Silicon + Intel)

---

## Resource Usage

Typical idle footprint:

- **Memory (RAM): ~25–30 MB**
- **CPU:** ~0% when idle

Measured using `ps` and Activity Monitor.

---

## Compatibility

- **macOS 11 Big Sur or newer**
- Intel (x86_64) and Apple Silicon (arm64)

---

## Shortcut

| Action | Shortcut |
|------|---------|
| Toggle Alacritty | **Ctrl + `** |

> This application works **only with Alacritty**. Other terminal emulators are intentionally not supported.

---

## Recommended Alacritty Configuration

### TOML (`alacritty.toml`)

```toml
[window]
decorations = "Buttonless"

[window.position]
x = 0
y = 0

[window.dimensions]
columns = 265
lines = 30

[window.padding]
x = 6
y = 6
```

### YAML (`alacritty.yml`)

```yaml
window:
  decorations: Buttonless

  position:
    x: 0
    y: 0

  dimensions:
    columns: 265
    lines: 30

  padding:
    x: 6
    y: 6
```

---

## Start at Login

Open **System Settings → General → Login Items**
Add **QuakeAlacritty.app** to *Open at Login*.

---

## Recommended Stack

- **Alacritty**
- **Zellij** – https://zellij.dev
- **Oh My Zsh**

**QuakeAlacritty + Alacritty + Zellij + Oh My Zsh = ❤️**

---

## Continuous Integration

This repository uses **GitHub Actions** to:

- Build the app with Xcode
- Generate a universal binary (arm64 + x86_64)
- Publish build artifacts automatically

See `.github/workflows/build.yml` for details.

---

## License

MIT License

---

## Philosophy

One shortcut.
One terminal.
One job.
Done efficiently.
