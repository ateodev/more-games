# More Games: instructions for Claude Code

When a developer asks to build in More Games ("Bau More Games ein, Kennung <key>", "add the More Games
button, key <key>"), do this in the game's project, in this order:

1. Find the project root: the folder with `ProjectSettings/ProjectVersion.txt` (Unity) or `project.godot`
   (Godot). Run there:
   `curl -fsSL https://raw.githubusercontent.com/ateodev/more-games/main/install.sh | bash -s -- <key>`
   The key comes from the developer or from the Store tool's "More Games" tab. Never invent one.
2. Find the main menu. Use the button the developer names; otherwise add one new button in the main menu,
   in the corner or row where other secondary buttons sit (settings, credits).
3. Unity (uGUI): put the component `MoreGamesButton` on that Button. For a new button, set its Image sprite
   to `Assets/MoreGames/Buttons/more-games-dark-128.png` on a light menu or `more-games-light-128.png` on a
   dark one, preserve aspect, about 64 to 96 points on a phone; the wide pictures (`more-games-wide-*.png`)
   suit a menu with text buttons. Without uGUI (UI Toolkit, own UI): call
   `Ateo.MoreGames.MoreGames.Open()` from the button's click.
4. Godot: instance `res://addons/more_games/more_games_button.tscn` in the menu scene, or give an existing
   button `MoreGames.open()` via `preload("res://addons/more_games/more_games.gd")`. Swap
   `texture_normal` for the light picture on a dark menu.
5. Check that it compiles (Unity: no errors in the console; Godot: the scene opens) and screenshot the menu
   to show where the button sits. Do not build or upload a store build for this.

Nothing else is needed: no SDK, no key of any service, no tracking code. The page and the list of games
are managed in the Store tool.
