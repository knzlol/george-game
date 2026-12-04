extends CharacterBody2D

@export var chase_speed := 390.0
@export var gravity := 1450.0

@onready var target: Node2D = get_parent().get_node_or_null("LadaCar")

func _ready() -> void:
	$Area2D.body_entered.connect(_on_area_2d_body_entered)

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity.y += gravity * delta

	if target != null and is_instance_valid(target):
		var diff_x := target.global_position.x - global_position.x
		if absf(diff_x) > 12.0:
			var dir := signf(diff_x)
			velocity.x = dir * chase_speed
			$PoliceCar.flip_h = dir > 0.0
		else:
			velocity.x = 0.0

		#if is_on_floor() and target.global_position.y < global_position.y - 60.0:
			#velocity.y = -500.0

	move_and_slide()

func _on_area_2d_body_entered(body: Node) -> void:
	if body == target:
		get_tree().reload_current_scene()
