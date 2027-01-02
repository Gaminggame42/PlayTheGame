class_name TrueCamera extends Camera2D


func _zoom(selected_zoom : Vector2, time: float) -> void:
	var zoom_tween : Tween = create_tween().set_ease(Tween.EASE_OUT)
	zoom_tween.tween_property(self, "zoom", selected_zoom, time)
	
func shake(intensity : float, nb: int) -> void:
	var shake_tween : Tween = create_tween().set_ease(Tween.EASE_OUT).set_loops(nb)
	shake_tween.tween_property(self, "position", Vector2(10,5) * intensity, 0.1)
	shake_tween.tween_property(self, "position", Vector2(-10,2) * intensity, 0.1)
	shake_tween.tween_property(self, "position", Vector2(0,40) * intensity, 0.1)
	shake_tween.tween_property(self, "position", Vector2(4,-50) * intensity, 0.1)
	
