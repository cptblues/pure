class_name IsoObject
extends Node2D

@export var world_position: Vector3 = Vector3.ZERO:
	set(value):
		world_position = value
		update_screen_position()


func _ready() -> void:
	update_screen_position()


func update_screen_position() -> void:
	position = IsoMath.world_to_screen(world_position)


func move_world(delta: Vector3) -> void:
	world_position += delta


func get_sort_key() -> float:
	return world_position.x + world_position.y + world_position.z * 0.01
