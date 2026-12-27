# default_project

Default [Blazium](https://github.com/blazium-games/blazium) / Godot 4 project template for multiuser editor hosting.

Used as the starter project when creating new instances via the [game-creator](https://github.com/blazium-games/game-creator) multiuser service.

## Requirements

- Blazium 4.3+ (Godot 4 compatible)

## Usage

Clone this repo (or copy the files) into your projects directory, then open `project.godot` in the Blazium editor.

For headless multiuser server hosting, point the instance manager at this project path.

Run the project to open the starter menu. **Start Game** shows the example HUD. **Main Menu** returns to the menu. Replace this preview in `scenes/main.tscn` as you add gameplay. The reusable menu still has a Settings button, hidden in the starter until a settings screen is connected.

To check the menu and HUD after importing the project, run your editor executable with `--headless --path . --script res://tests/startup.gd`. The check prints `Starter menu and HUD passed` and exits with code 0 on success.
