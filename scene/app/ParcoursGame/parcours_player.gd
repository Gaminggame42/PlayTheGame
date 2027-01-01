extends CharacterBody2D

const SPEED := 300.0
const ACCELERATION := 2000.0
const FRICTION := 2500.0
const AIR_ACCELERATION := 1400.0

const JUMP_VELOCITY := -600.0
const CRYSTAL_JUMP_VELOCITY := -500.0  # impulsion constante du cristal
const JUMP_CUT := 0.5                  # part de la vitesse gardée si on relâche tôt
const FALL_GRAVITY_MULTIPLIER := 1.6   # chute plus rapide que la montée
const APEX_THRESHOLD := 80.0           # zone proche du sommet du saut
const APEX_GRAVITY_MULTIPLIER := 0.6   # léger flottement au sommet
const MAX_FALL_SPEED := 900.0
const COYOTE_TIME := 0.1               # saut permis juste après le bord
const JUMP_BUFFER_TIME := 0.1          # saut mémorisé juste avant d'atterrir

var coyote_timer := 0.0
var jump_buffer_timer := 0.0
var wall_jump := false
var is_crystal_jumping := false

@export var tile_map: TileMapLayer
@export var line: PackedScene
var line_instance: Line2D
var spawn: Vector2
var max_point: int = 30

func _ready() -> void:
	line_instance = line.instantiate()
	get_parent().add_child.call_deferred(line_instance)
	spawn = global_position

func teleport() -> void:
	set_physics_process(false)
	var tween: Tween = create_tween().set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)
	tween.tween_property(self, "global_position", spawn, 1)
	await tween.finished
	set_physics_process(true)

func _physics_process(delta: float) -> void:
	# Fin du saut de cristal une fois au sommet ou au sol
	if is_on_floor() or velocity.y >= 0.0:
		is_crystal_jumping = false

	# Chronomètres
	if is_on_floor() or wall_jump:
		coyote_timer = COYOTE_TIME
	else:
		coyote_timer -= delta

	if Input.is_action_just_pressed("ui_accept"):
		jump_buffer_timer = JUMP_BUFFER_TIME
	else:
		jump_buffer_timer -= delta

	# Gravité
	if not is_on_floor():
		var multiplier := 1.0
		if absf(velocity.y) < APEX_THRESHOLD and Input.is_action_pressed("ui_accept") and not is_crystal_jumping:
			multiplier = APEX_GRAVITY_MULTIPLIER
		elif velocity.y > 0.0:
			multiplier = FALL_GRAVITY_MULTIPLIER
		velocity += get_gravity() * multiplier * delta
		velocity.y = minf(velocity.y, MAX_FALL_SPEED)

	# Saut normal
	if jump_buffer_timer > 0.0 and coyote_timer > 0.0:
		velocity.y = JUMP_VELOCITY
		jump_buffer_timer = 0.0
		coyote_timer = 0.0
		is_crystal_jumping = false
		# Bouton déjà relâché (saut mémorisé) : petit saut
		if not Input.is_action_pressed("ui_accept"):
			velocity.y *= JUMP_CUT

	# Saut variable (ignoré pendant un saut de cristal)
	if Input.is_action_just_released("ui_accept") and velocity.y < 0.0 and not is_crystal_jumping:
		velocity.y *= JUMP_CUT

	# Déplacement horizontal
	var direction := Input.get_axis("ui_left", "ui_right")
	if direction:
		var accel := ACCELERATION if is_on_floor() else AIR_ACCELERATION
		velocity.x = move_toward(velocity.x, direction * SPEED, accel * delta)
	else:
		var friction := FRICTION if is_on_floor() else AIR_ACCELERATION
		velocity.x = move_toward(velocity.x, 0.0, friction * delta)

	wall_check()
	move_and_slide()

func _on_end_crystal_body_entered(body: Node2D) -> void:
	get_parent().get_parent().next_level()

func wall_check() -> void:
	wall_jump = false
	if is_on_wall_only():
		var normal: Vector2i = Vector2i(-get_wall_normal().round())
		var cell_pos: Vector2i = tile_map.local_to_map(tile_map.to_local(global_position))
		var wall_cell = tile_map.get_cell_atlas_coords(cell_pos + normal)
		if wall_cell != Vector2i.ZERO:
			wall_jump = true

func jump() -> void:
	velocity.y = CRYSTAL_JUMP_VELOCITY
	is_crystal_jumping = true
	coyote_timer = 0.0
	jump_buffer_timer = 0.0

func _on_timer_timeout() -> void:
	line_instance.add_point(global_position)
	if line_instance.points.size() > max_point:
		line_instance.remove_point(0)
