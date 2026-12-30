extends Menu

@onready var ParametreMenu = $"../ParametreMenu"
@onready var Credits = $"../Credits"
@onready var Bureau : String = "res://scene/Bureau/bureau.tscn"


func _on_credits_pressed() -> void:
	get_parent().menu_change(Credits, self)

func _on_parametre_pressed() -> void:
	get_parent().menu_change(ParametreMenu, self) 

func _on_quit_game_pressed() -> void:
	Global.remove_scene(get_parent())

	
