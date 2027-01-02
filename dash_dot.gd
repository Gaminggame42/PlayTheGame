extends Area2D

@export var sound : AudioStreamMP3
@export var pop : AudioStreamMP3
@export var cercle : Sprite2D
@export var code := false
@export var code_nb : int

var tween : Tween
var use := false

func _ready() -> void:
	var cercle_tween : Tween = create_tween().set_loops().set_ease(Tween.EASE_OUT)
	cercle_tween.tween_property(cercle, "scale:x", -0.09, 0.8)
	cercle_tween.tween_property(cercle, "scale:x", 0.09, 0.8)
	
func _on_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D and not use:
		if tween and tween.is_valid():
			tween.kill()
		if code:
			get_parent().combinaison_draw(self)
			cercle.modulate = Color(0.162, 0.646, 0.0, 1.0)
		use = true
		SoundGlobal.jouer(sound, 0, randf_range(0.8, 1.3))
		body.jump()
		monitoring = false
		tween = create_tween()
		tween.tween_property(self, "scale", Vector2.ZERO, 0.3)
		tween.tween_interval(2)
		await tween.finished
		tween = create_tween().set_trans(Tween.TRANS_ELASTIC)
		tween.tween_property(self, "scale", Vector2.ONE, 1)
		await get_tree().create_timer(0.3).timeout
		SoundGlobal.jouer(pop, 0, randf_range(0.8, 1.3))
		await tween.finished
		use = false
		
