extends Node2D

func _draw() -> void:
	for x in Constants.GRID_WIDTH + 1:
		draw_line(
			Vector2(x * Constants.CELL_SIZE, 0),
			Vector2(x * Constants.CELL_SIZE, Constants.GRID_HEIGHT * Constants.CELL_SIZE),
			Color.DIM_GRAY
		)
	for y in Constants.GRID_HEIGHT + 1:
		draw_line(
			Vector2(0, y * Constants.CELL_SIZE),
			Vector2(Constants.GRID_WIDTH * Constants.CELL_SIZE, y * Constants.CELL_SIZE),
			Color.DIM_GRAY
		)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	queue_redraw()
