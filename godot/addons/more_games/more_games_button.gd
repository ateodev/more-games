# A TextureButton that opens the More Games page. Works in Godot 3 and 4.
extends TextureButton

const MoreGames = preload("res://addons/more_games/more_games.gd")


func _pressed():
	MoreGames.open()
