extends Node2D

@export var icon : Texture2D
@export var LEVEL : Array[String]
var level_nb := 0

func _on_play_pressed() -> void:
	$UI.hide()

func _ready() -> void:
	next_level()

func next_level(next : bool = false) -> void:
	if next:
		level_nb += 1
	for child in get_children():
		if child.is_in_group("Level"):
			child.queue_free()
	await get_tree().process_frame
	var lvl : PackedScene = load(LEVEL[level_nb])
	var lvl_instance : Node2D = lvl.instantiate()
	add_child(lvl_instance)
