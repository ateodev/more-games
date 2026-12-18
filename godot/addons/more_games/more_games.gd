# More Games: opens the page with the other games of the portfolio.
# Call MoreGames.open() from any button, or use more_games_button.tscn.
# The game key and the page address are in config.gd, written by the installer.
const Config = preload("res://addons/more_games/config.gd")


static func url():
	var platform = "ios" if OS.get_name() == "iOS" else "android"
	return "%s?g=%s&p=%s" % [Config.PAGE_URL, Config.GAME_KEY, platform]


static func open():
	OS.shell_open(url())
