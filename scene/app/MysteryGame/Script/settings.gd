extends Menu

@onready var GameMenu = $"../GameMenu"


func _on_back_pressed() -> void:
	get_parent().menu_change(GameMenu, self)
