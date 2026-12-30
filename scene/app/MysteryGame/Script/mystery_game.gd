extends Node

@export var icon : Texture2D
@onready var intro = $Intro
@onready var GameMenu = $GameMenu

func menu_change(next_menu : Control, current : Control) -> void:
	next_menu.show()
	current.hide()
	
func start_game() -> void:
	intro.hide()
	GameMenu.show()
	
	
