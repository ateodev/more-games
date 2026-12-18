#!/usr/bin/env bash
# Runs install.sh from this checkout against made up Unity and Godot projects.
set -euo pipefail
HERE="$(cd "$(dirname "$0")/.." && pwd)"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
fail() { echo "FAIL: $*" >&2; exit 1; }
run() { (cd "$1" && MORE_GAMES_SOURCE="$HERE" bash "$HERE/install.sh" "${@:2}"); }

# Unity
mkdir -p "$TMP/u/ProjectSettings" "$TMP/u/Assets" && echo "m_EditorVersion: 2022.3.62f3" > "$TMP/u/ProjectSettings/ProjectVersion.txt"
run "$TMP/u" theoperator > /dev/null
for f in MoreGames.cs MoreGamesButton.cs MoreGamesConfig.cs Buttons/more-games-dark-128.png Buttons/more-games-wide-light.png; do
  [ -f "$TMP/u/Assets/MoreGames/$f" ] || fail "Unity: $f missing"
done
grep -q 'GameKey = "theoperator"' "$TMP/u/Assets/MoreGames/MoreGamesConfig.cs" || fail "Unity: key not written"
grep -q 'PageUrl = "https://' "$TMP/u/Assets/MoreGames/MoreGamesConfig.cs" || fail "Unity: page address not written"
echo "// own change" >> "$TMP/u/Assets/MoreGames/MoreGames.cs"
run "$TMP/u" theoperator > /dev/null
grep -q "own change" "$TMP/u/Assets/MoreGames/MoreGames.cs" && fail "Unity: a second run did not update the files"
grep -q 'GameKey = "theoperator"' "$TMP/u/Assets/MoreGames/MoreGamesConfig.cs" || fail "Unity: key lost on a second run"

# Godot 4 and Godot 3
for v in 5 4; do
  d="$TMP/g$v"; mkdir -p "$d" && printf 'config_version=%s\n' "$v" > "$d/project.godot"
  run "$d" farmer > /dev/null
  for f in more_games.gd more_games_button.gd more_games_button.tscn config.gd buttons/more-games-light-64.png; do
    [ -f "$d/addons/more_games/$f" ] || fail "Godot $v: $f missing"
  done
  grep -q 'GAME_KEY = "farmer"' "$d/addons/more_games/config.gd" || fail "Godot $v: key not written"
  want=$([ "$v" = 5 ] && echo 'format=3' || echo 'format=2')
  grep -q "$want" "$d/addons/more_games/more_games_button.tscn" || fail "Godot $v: wrong scene format"
done

# Refusals: nothing copied
mkdir -p "$TMP/none"
run "$TMP/none" farmer > /dev/null 2>&1 && fail "no engine: should refuse"
[ -z "$(ls -A "$TMP/none")" ] || fail "no engine: something was copied"
run "$TMP/u" "Bad Key" > /dev/null 2>&1 && fail "bad key: should refuse"
run "$TMP/u" > /dev/null 2>&1 && fail "no key: should refuse"

echo "install.test.sh: all passed"
