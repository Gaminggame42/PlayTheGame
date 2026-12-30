class_name Page extends Window

@export var icon : CompressedTexture2D

func _on_close_requested() -> void:
	queue_free()
