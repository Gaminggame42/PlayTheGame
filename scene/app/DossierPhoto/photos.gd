extends Window

@export var icon : Texture2D

func _on_close_requested() -> void:
	queue_free()
