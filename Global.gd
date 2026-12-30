extends Node

@onready var GameManager = get_tree().root.get_node("GameManager")

func change_scene(next_scene : String, current) -> void:
	current.queue_free()
	var scene = load(next_scene)
	var scene_instance = scene.instantiate()
	GameManager.add_child(scene_instance)

func add_scene(next_scene : String, texture : CompressedTexture2D = null) -> void:
	var scene = load(next_scene)
	var scene_instance = scene.instantiate()
	if texture:
		scene_instance.icon = texture
	GameManager.add_child(scene_instance)

func remove_scene(scene: Node) -> void:
	scene.queue_free()

func menu_change(current : Control, next_menu : Control) -> void:
	print(current, next_menu)
	current.hide()
	next_menu.show()
