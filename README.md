# More games button

A "More games" button for Unity and Godot. It opens a page with other games of the portfolio; a tap on a
game opens the App Store or Google Play. Which games appear is managed in the Store tool, tab
"More Games".

![Buttons](docs/buttons.png)

## Install

In the root folder of the game's project:

```bash
curl -fsSL https://raw.githubusercontent.com/ateodev/more-games/main/install.sh | bash -s -- <game key>
```

Or tell Claude Code: "Bau More Games ein, Kennung <game key>. Anleitung:
https://raw.githubusercontent.com/ateodev/more-games/main/CLAUDE.md". The Store tool's "More Games" tab shows
both, ready to copy, with the key filled in.

Then:

- **Unity:** put the component `MoreGamesButton` on a Button. Pictures: `Assets/MoreGames/Buttons`.
  Without uGUI, call `Ateo.MoreGames.MoreGames.Open()`.
- **Godot 3 or 4:** drag `addons/more_games/more_games_button.tscn` into a menu. Pictures:
  `addons/more_games/buttons`.

Running the command again updates the files.

## Pictures

`more-games-dark-*` (white A on dark) and `more-games-light-*` (dark A on white) at 64, 128 and 256 px,
and `more-games-wide-*` with the words "More games" (384×96, for 192×48 points). To change them, edit
`buttons/build-buttons.mjs` and run `npm install && npm run buttons`.

## Test

`npm test` installs into made up Unity and Godot projects and checks the result.
