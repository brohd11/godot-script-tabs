# Godot Script Tabs

Simple splittable tabs for the ScriptEditor in Godot 4.4+
Working on Linux, Mac, Windows

Righting click the tab or sidebar item list will show an "Open In Split" popup. You can move the selected script to an existing split or new split here.

Drag to rearrange tabs between splits. Empty splits will free themselves.

Open splits and tab order are saved between sessions.

## Install

This plugin uses external dependencies packaged with [GDPackage](https://github.com/brohd11/godot-gdpackage.git),
download the latest package from releases, it includes the required dependencies.

The dependency repos can be found in the require key of [plugin.cfg](./plugin.cfg

You can also use [gdaddon](https://github.com/brohd11/gdaddon) to manage the installation.
It is a TUI package/repo manager that can install and update addons for you.

In your project:
```sh
gdaddon install <owner/repo>
```


![Two script editors in side by side splits.](export_ignore/readme/script-tabs.jpg)
