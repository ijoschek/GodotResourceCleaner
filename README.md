# Godot Resource Cleaner

![Godot Resource Cleaner](images/header.png)

[![Godot Version](https://img.shields.io/badge/Godot-4.x-blue?style=for-the-badge&logo=godot-engine)](https://godotengine.org/)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg?style=for-the-badge)](LICENSE)
[![GitHub release](https://img.shields.io/github/v/release/ijoschek/GodotResourceCleaner?style=for-the-badge)](https://github.com/ijoschek/GodotResourceCleaner/releases)
[![Discord](https://img.shields.io/discord/705291584563839086?style=for-the-badge&logo=discord&label=Discord)](https://discord.com/invite/tbv9zUyPpQ)

**Godot Resource Cleaner is a simple but powerful add-on that helps you keep your project and export builds neat and lightweight.**

## What it does:
Over time, projects accumulate unused assets and clutter. Resource Cleaner scans your project at the file system level. This allos it to detect not just unused Godot resources, but also non-imported files (like `.aseprite, .psd, .blend`, etc.).

![Screenshot](images/screen.png)

## Key Features:

- System-Level Scanning: Detects files directly on disk (including non-imported files).
- Find Orphaned Files: Identify unused resources, empty folders, and leftover project clutter.
- Keep List Protection: Add files to a persistent Keep List to prevent accidental deletion.
- Bulk Cleanup: Select and delete unnecessary files in bulk from within the editor.
- Custom Filters: Narrow down your scan using precise file, extension, and folder filters.

## Why it's useful:

A clean project means less storage usage, smaller exports and faster loading times. By scanning on a file system basis, Resource Cleaner ensures your entire project repository stays lean.

## Installation:

### Asset Library

- In Godot, open the `AssetLib` tab.
- Search and select "Godot Resource Cleaner".
- Download and install the plugin.
- Enable the plugin inside `Project > Project Settings > Plugins`.

### Github Releases

- Download a [release build](https://github.com/ijoschek/GodotResourceCleaner/releases/).
- Extract the zip file and place the `godotresourcecleaner` folder inside your project’s `addons` directory.
- Enable the plugin inside `Project > Project Settings > Plugins`.

### Itch.io

- Download on [itch.io](https://freetimedev.itch.io/godot-resource-cleaner)
- Extract the zip file and place the `godotresourcecleaner` folder inside your project’s `addons` directory.
- Enable the plugin inside `Project > Project Settings > Plugins`.

## Usage:

After enabling the plugin, open Godot Resource Cleaner from the top-right corner of the editor.

![Usage](images/usage.png)

### Interface & Key Operations

![Main](images/main.png)

The main interface gives you access to four core tools:

- **Scan:** Runs a complete scan of your project directory. Once finished, it lists all detected resources and files without active dependencies. Select one or multiple items, then choose to either:
  - **Add to Keep List** (bottom-left): Excludes selected files from future scans.
  - **Delete** (bottom-right): Removes selected files from disk.
- **Keep List:** Opens the Keep List manager to view or remove protected files.
- **Clean:** Opens a pop-up to remove orphaned `.import` and `.uid` files, as well as empty directories.
- **Settings:** (Advanced) Opens options to configure scanning filters, ignore patterns, and folder exclusions.

### Understanding the Keep List (IMPORTANT)
Static analysis cannot detect every way a file is used in Godot. Assets might show up as "unused" if they are:
- Defined in Project Settings: Main startup scene, application icons, custom splash screens, etc.
- Loaded dynamically at runtime: Files accessed via string paths in load(), preload(), etc.

Always review scan results carefully and add your core runtime assets, main scenes, and project settings to the Keep List.

## Godot 3.x Support

If you are using Godot 3.x, a community-maintained compatible version is available here:
https://github.com/navinmotion/GodotResourceCleaner/tree/godot-3.x

Huge thanks to [@navinmotion](https://github.com/navinmotion) for creating and sharing this branch.

## Disclaimer:

⚠️ Use with caution and make backups. This tool is provided as-is, without any warranty of any kind.