extends Panel

@export var notif : AudioStreamMP3

func new_notif(text : String, notif_time: float) -> void:
	$MarginContainer/HBoxContainer/Label.text = text
	SoundGlobal.jouer(notif)
	position = Vector2(1160, 70)
	modulate = Color(1.0, 1.0, 1.0, 1.0)
	show()
	var tween : Tween = create_tween().set_ease(Tween.EASE_OUT)
	tween.tween_property(self, "position:x", 964, 0.4)
	await tween.tween_interval(notif_time).finished
	tween.tween_property(self, "modulate", Color(1.0, 1.0, 1.0, 0.0), 0.4)
	await tween.finished
	self.hide()
	
