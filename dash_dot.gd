extends Area2D

var tween : Tween
var use := false
func _on_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D and not use:
		if tween and tween.is_valid():
			tween.kill()
		use = true
		body.jump()
		monitoring = false
		tween = create_tween()
		tween.tween_property(self, "scale", Vector2.ZERO, 0.3)
		tween.tween_interval(2)
		await tween.finished
		tween = create_tween().set_trans(Tween.TRANS_ELASTIC)
		tween.tween_property(self, "scale", Vector2.ONE, 1)
		await tween.finished
		use = false
		
