@tool

extends VBoxContainer

@export var texture : CompressedTexture2D :
	set(value):
		texture = value
		$LogoButton.texture_normal = texture

@export var Scene : String = "DEFAULT"

@export var App_name : String = "DEFAULT" :
	set(value):
		$Label.text = value
		App_name = value
		name = value

var double_click := false

func _on_logo_button_pressed() -> void:
	if double_click:
		Global.add_scene(Scene, texture)
		return
	double_click = true
	await get_tree().create_timer(0.25).timeout
	double_click = false
