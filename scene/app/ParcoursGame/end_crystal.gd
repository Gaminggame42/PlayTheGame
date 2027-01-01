extends Area2D
var end := false
@export var anime : AnimationPlayer
@export var activation : AudioStreamMP3


func _on_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D and not end:
		end = true
		anime.play("Finish")
		SoundGlobal.jouer(activation)
		
func change_level() -> void:
	get_parent().get_parent().next_level(true)
