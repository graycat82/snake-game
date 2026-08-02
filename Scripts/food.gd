class_name Food
extends Node2D

var cell: Vector2i = Vector2i(5, 5)

var rng := RandomNumberGenerator.new()

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	rng.randomize()

func _draw() -> void:
	var rect := Rect2(
		Vector2(cell) * Constants.CELL_SIZE,
		Vector2(Constants.CELL_SIZE, Constants.CELL_SIZE)
	)
	
	draw_rect(rect, Color.RED)

func respawn(blocked_cells: Array[Vector2i]) -> void:
	while true:
		var candidate := Vector2i(
			rng.randi_range(0, Constants.GRID_WIDTH - 1),
			rng.randi_range(0, Constants.GRID_HEIGHT - 1)
		)
		
		if not blocked_cells.has(candidate):
			cell = candidate
			queue_redraw()
			return
