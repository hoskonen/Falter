class_name GridSystem

const TILE_SIZE: int = 16


static func cell_to_world(cell: Vector2i) -> Vector2:
	return Vector2(cell.x * TILE_SIZE, cell.y * TILE_SIZE)


static func cell_to_world_center(cell: Vector2i) -> Vector2:
	return Vector2(
		cell.x * TILE_SIZE + TILE_SIZE * 0.5,
		cell.y * TILE_SIZE + TILE_SIZE * 0.5,
	)


static func world_to_cell(world_pos: Vector2) -> Vector2i:
	return Vector2i(
		floori(world_pos.x / TILE_SIZE),
		floori(world_pos.y / TILE_SIZE),
	)


static func snap_world_to_cell_center(world_pos: Vector2) -> Vector2:
	return cell_to_world_center(world_to_cell(world_pos))
