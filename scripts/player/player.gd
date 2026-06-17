class_name Player
extends IsoObject

@export var move_speed := 4.0

const BODY_COLOR := Color(0.95, 0.85, 0.45, 1.0)
const FEET_COLOR := Color(0.1, 0.1, 0.1, 1.0)


func _physics_process(delta: float) -> void:
	var input_direction := Input.get_vector(
		"move_left",
		"move_right",
		"move_up",
		"move_down"
	)

	if input_direction == Vector2.ZERO:
		return

	var world_direction := screen_direction_to_world_direction(input_direction)

	move_world(Vector3(
		world_direction.x,
		world_direction.y,
		0.0
	) * move_speed * delta)


func screen_direction_to_world_direction(input_direction: Vector2) -> Vector2:
	var world_direction := Vector2(
		input_direction.x + input_direction.y,
		input_direction.y - input_direction.x
	)

	if world_direction != Vector2.ZERO:
		world_direction = world_direction.normalized()

	return world_direction


func _draw() -> void:
	draw_rect(Rect2(Vector2(-32, -80), Vector2(64, 80)), BODY_COLOR)
	draw_circle(Vector2.ZERO, 3.0, FEET_COLOR)
