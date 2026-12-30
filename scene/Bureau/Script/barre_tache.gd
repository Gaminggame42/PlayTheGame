extends Panel

var app_list : Array[Node] = []
@export var fenetre : PackedScene
@onready var Tache = $MarginContainer/HBoxContainer

func add_window(node: Node) -> void:
	var instance = fenetre.instantiate()
	instance.node = node
	app_list.append(instance)
	Tache.add_child(instance)
	instance.set_texture(node.icon)
	instance.pivot_offset = instance.size/2
	var tween : Tween = create_tween()
	tween.set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_BOUNCE)
	tween.tween_property(instance, "scale", Vector2(1.5, 1.5), 0.3).from(Vector2(1.0, 1.0))
	tween.tween_property(instance, "scale", Vector2(1.0, 1.0), 0.3)
	
func remove_window(node) -> void:
	for i in app_list:
		if i.node == node:
			app_list.erase(i)
			var tween : Tween = create_tween()
			tween.set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_BOUNCE)
			tween.tween_property(i, "scale", Vector2.ZERO, 0.3).set_ease(Tween.EASE_OUT)
			await tween.finished
			i.queue_free()
			return
			
