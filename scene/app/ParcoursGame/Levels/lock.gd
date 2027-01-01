extends Node2D

@export var line : Line2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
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
			%AnimationPlayer.play("Unlock")
			await get_tree().create_timer(2).timeout
			queue_free()
		error = false
		code_nb = 0
		await get_tree().create_timer(2).timeout


		line.points = []
