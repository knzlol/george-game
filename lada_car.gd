extends CharacterBody2D

@export var max_speed := 460.0
@export var acceleration := 1400.0
@export var jump_velocity := -560.0
@export var gravity := 1450.0
@export var max_jumps := 2

var jumps_left := 2

func _ready() -> void:
	jumps_left = max_jumps

func _physics_process(delta: float) -> void:
	if is_on_floor():
		jumps_left = max_jumps
	else:
		velocity.y += gravity * delta

	if Input.is_action_just_pressed("jump") and jumps_left > 0:
		velocity.y = jump_velocity
		jumps_left -= 1

	var direction := Input.get_axis("move_left", "move_right")
	if direction != 0.0:
		velocity.x = move_toward(velocity.x, direction * max_speed, acceleration * delta)
		var flip := direction > 0.0
		$Jiga.flip_h = flip
		$George.flip_h = flip
	else:
		velocity.x = move_toward(velocity.x, 0.0, acceleration * delta)

	move_and_slide()
