extends Node2D

@export var line : Line2D
@export var rugissement : AudioStreamMP3
@export var rumbling : AudioStreamMP3


var error = false
var code_nb := 0

func combinaison_draw(DashDot : Area2D) -> void:
	var point : Vector2 = line.to_local(DashDot.global_position)
	if line.points.has(point):
		return
	line.add_point(point)
	if DashDot.code_nb == code_nb + 1:
		code_nb += 1
	else:
		error = true
	if line.points.size() == 7:
		if not error:
			for i in get_children():
				if i is Area2D:
					i.queue_free()
			SoundGlobal.jouer(rumbling)
			%AnimationPlayer.play("Unlock")
			get_viewport().get_camera_2d()._zoom(Vector2(1.4,1.4), 5)
			get_viewport().get_camera_2d().shake(10, 1000)
			await get_tree().create_timer(2).timeout
			var tween : Tween = create_tween().set_ease(Tween.EASE_OUT)
			tween.tween_property(self, "modulate", Color(1.0, 1.0, 1.0, 0.0), 3)
			await tween.finished
			hide()
			Global.GameManager.notif.new_notif("Vous n'ête plus seul dans cet ordinateur ...", 4)
			SoundGlobal.jouer(rugissement)
			%GPUParticles2D.emitting = true
			%Logo.show()
			await get_tree().create_timer(5).timeout
			get_parent().get_parent().queue_free()
		error = false
		code_nb = 0
		await get_tree().create_timer(2).timeout
		line.points = []
		for i in get_children():
			if i is Area2D:
				i.cercle.modulate = Color(3.266, 0.0, 3.07, 1.0)
