class_name Menu 
extends Control

func _ready() -> void:
	connect("visibility_changed", _on_visibility_changed)
	for child in get_children():
		child.pivot_offset = child.size/2
		
func _on_visibility_changed() -> void:
	if visible:
		var tween : Tween = create_tween()
		tween.set_parallel(true)
		for child in get_children():
			tween.tween_property(child, "scale", Vector2(1.0, 1.0), 0.3).from(Vector2(1.5, 1.5)).set_trans(Tween.TRANS_BOUNCE)
