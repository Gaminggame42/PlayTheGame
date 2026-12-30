extends Control

func _on_timer_timeout() -> void:
	get_parent().start_game()
