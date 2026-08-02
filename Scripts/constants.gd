class_name Constants
extends RefCounted

const CELL_SIZE := 32
const GRID_WIDTH := 20
const GRID_HEIGHT := 20

static func create_initial_snake() -> Array[Vector2i]:
	return [
		Vector2i(10, 10),
		Vector2i(9, 10),
		Vector2i(8, 10)
	]

enum Direction {
	UP,
	DOWN,
	LEFT,
	RIGHT
}

enum MoveResult {
	MOVED,
	HIT_WALL,
	HIT_SELF
}
