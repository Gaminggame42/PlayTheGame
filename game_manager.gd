extends Node

@onready var BarreTache = %BarreTache
@export var start : AudioStreamMP3
@export var notif : Panel

func _ready() -> void:
	SoundGlobal.jouer(start)
func _on_child_entered_tree(node: Node) -> void:
	if node.is_in_group("Page"):
		BarreTache.add_window(node)


func _on_child_exiting_tree(node: Node) -> void:
	if node.is_in_group("Page"):
		print("allo")
		BarreTache.remove_window(node)


func _on_hide_task_pressed() -> void:
	BarreTache.visible = !BarreTache.visible


func _on_quit_game_pressed() -> void:
	get_tree().quit()


func _on_timer_batterie_timeout() -> void:
	OS.create_instance([])
	get_tree().quit()
