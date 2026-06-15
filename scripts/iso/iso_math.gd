class_name IsoMath

const TILE_WIDTH := 32.0
const TILE_HEIGHT := 16.0
const HEIGHT_STEP := 12.0


static func world_to_screen(world_position: Vector3) -> Vector2:
	return Vector2(
		(world_position.x - world_position.y) * TILE_WIDTH / 2.0,
		(world_position.x + world_position.y) * TILE_HEIGHT / 2.0 - world_position.z * HEIGHT_STEP
	)
