---
title: "koko.spaces"
description: "Named workspaces and drag-to-snap zones for macOS, in a native Swift menu-bar app."
summary: "Named workspaces and drag-to-snap zones for macOS. A menu-bar app that groups your windows by task, switches between them with one key, and needs no config file."
date: 2026-11-17
tags: ["swift", "swiftui", "macos", "window-manager"]
ShowReadingTime: false
ShowWordCount: false
---

Named workspaces and drag-to-snap zones for macOS. A menu-bar app that groups your windows by task, switches between them with one key, and needs no config file. Built with [Claude Code](https://docs.anthropic.com/en/docs/claude-code) with human review.

> **macOS only** — Apple Silicon, macOS 26 or later. There is no stable release yet; the nightly builds may be broken or incomplete.

## Features

- **Workspaces** — numbered 1 to 9, named, with membership per window rather than per app
- **Zones, drag and snap** — zones show while you drag a window; drop it into one
- **Build mode and templates** — Halves, Thirds, 60 / 40, Quarters and your own layouts
- **Parked, not minimized** — hidden workspaces move their windows just off-screen, with no private macOS APIs
- **Multiple displays** — each display shows its own workspace
- **Recovery** — the desk is saved and restored across restarts
- **The `koko` command** — read and change the desk from scripts or Raycast, with JSON replies

## Stack

| Layer | Technology |
|-------|-----------|
| Language | Swift 6 (strict concurrency) |
| UI | SwiftUI and AppKit |
| Window control | Accessibility API, CoreGraphics, event tap |
| Dependencies | None |

## Privacy

koko.spaces runs locally and makes no network calls.

## Links

- [Website](https://spaces.koko.legal)
- [Download the latest nightly](https://github.com/diegorv/koko.spaces/releases/latest)
- [GitHub](https://github.com/diegorv/koko.spaces)
