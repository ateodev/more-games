#!/usr/bin/env bash
# More Games: installs the "More games" button into a Unity or Godot project.
# Run in the project's root folder:
#   curl -fsSL https://raw.githubusercontent.com/ateodev/more-games/main/install.sh | bash -s -- <game key>
# Running it again updates the files; the game key is written each time.
set -euo pipefail

KEY="${1:-}"
PAGE_URL="https://more-games-6yx0.web.app/"
TARBALL="https://github.com/ateodev/more-games/archive/refs/heads/main.tar.gz"

say() { echo "More Games: $*"; }
stop() { echo "More Games: $*" >&2; exit 1; }

[[ "$KEY" =~ ^[a-z0-9_]{1,40}$ ]] || stop "give the game key from the Store tool's More Games tab, for example: bash -s -- theoperator"

if [ -f ProjectSettings/ProjectVersion.txt ]; then ENGINE=unity
elif [ -f project.godot ]; then ENGINE=godot
else stop "run this in the root folder of a Unity project (with ProjectSettings/) or a Godot project (with project.godot)."
fi

if [ -n "${MORE_GAMES_SOURCE:-}" ]; then
  SRC="$MORE_GAMES_SOURCE"
else
  TMP="$(mktemp -d)"
  trap 'rm -rf "$TMP"' EXIT
  curl -fsSL "$TARBALL" | tar -xz -C "$TMP"
  SRC="$TMP/more-games-main"
fi

if [ "$ENGINE" = unity ]; then
  DEST="Assets/MoreGames"
  mkdir -p "$DEST"
  cp -R "$SRC/unity/MoreGames/." "$DEST/"
  cat > "$DEST/MoreGamesConfig.cs" <<EOF
// Written by the More Games installer. Run it again to change the key.
namespace Ateo.MoreGames
{
    public static class MoreGamesConfig
    {
        public const string GameKey = "$KEY";
        public const string PageUrl = "$PAGE_URL";
    }
}
EOF
  say "installed in $DEST for '$KEY'. Put the component MoreGamesButton on a Button; pictures are in $DEST/Buttons."
else
  DEST="addons/more_games"
  mkdir -p "$DEST"
  cp -R "$SRC/godot/addons/more_games/." "$DEST/"
  if grep -q '^config_version=5' project.godot; then SCENE=godot4; else SCENE=godot3; fi
  cp "$SRC/godot/templates/more_games_button.$SCENE.tscn" "$DEST/more_games_button.tscn"
  cat > "$DEST/config.gd" <<EOF
# Written by the More Games installer. Run it again to change the key.
const GAME_KEY = "$KEY"
const PAGE_URL = "$PAGE_URL"
EOF
  say "installed in $DEST for '$KEY'. Drag $DEST/more_games_button.tscn into a menu; pictures are in $DEST/buttons."
fi
