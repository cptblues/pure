extends Camera2D

@export var target := Node2D
@export var camera_offset := Vector2(0, -32)

func _process(_delta: float) -> void:
	if target == null:
		return

	global_position = target.global_position + camera_offset
