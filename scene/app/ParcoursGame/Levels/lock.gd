extends Node2D

@export var line : Line2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func combinaison_draw(DashDot : Area2D) -> void:
	var point : Vector2 = line.to_local(DashDot.global_position)
	if line.points.has(point):
		return
	line.add_point(point)
	if line.points.size() == 7:
		await get_tree().create_timer(20).timeout
		line.points = []
