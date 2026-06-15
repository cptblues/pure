extends Node2D

@export var grid_width := 10
@export var grid_height := 10

const TILE_COLOR := Color(0.35, 0.65, 0.35, 1.0)
const TILE_OUTLINE_COLOR := Color(0.15, 0.30, 0.15, 1.0)


func _draw() -> void:
	for x in grid_width:
		for y in grid_height:
			var screen_position := IsoMath.world_to_screen(Vector3(x, y, 0))
			_draw_iso_tile(screen_position)


func _draw_iso_tile(center: Vector2) -> void:
	var half_width := IsoMath.TILE_WIDTH / 2.0
	var half_height := IsoMath.TILE_HEIGHT / 2.0

	var points := PackedVector2Array([
		center + Vector2(0, -half_height),
		center + Vector2(half_width, 0),
		center + Vector2(0, half_height),
		center + Vector2(-half_width, 0)
	])

	draw_colored_polygon(points, TILE_COLOR)
	draw_polyline(points + PackedVector2Array([points[0]]), TILE_OUTLINE_COLOR, 1.0)
