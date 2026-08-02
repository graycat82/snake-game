class_name Snake
extends Node2D

var body: Array[Vector2i] = Constants.create_initial_snake()
var direction: Constants.Direction = Constants.Direction.RIGHT
var direction_next: Constants.Direction = Constants.Direction.RIGHT

var last_tail_position: Vector2i

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	queue_redraw()

func _draw() -> void:
	for i in body.size():
		var cell := body[i]

		var rect := Rect2(
			Vector2(cell) * Constants.CELL_SIZE,
			Vector2(Constants.CELL_SIZE, Constants.CELL_SIZE)
		)

		var color := Color.LIME_GREEN

		if i == 0:
			color = Color.GREEN

		draw_rect(rect, color)

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_up"):
		request_direction(Constants.Direction.UP)
	elif event.is_action_pressed("ui_down"):
		request_direction(Constants.Direction.DOWN)
	elif event.is_action_pressed("ui_left"):
		request_direction(Constants.Direction.LEFT)
	elif event.is_action_pressed("ui_right"):
		request_direction(Constants.Direction.RIGHT)

func request_direction(new_direction: Constants.Direction) -> void:
	match new_direction:
		Constants.Direction.UP:
			if direction != Constants.Direction.DOWN:
				direction_next = new_direction
		
		Constants.Direction.DOWN:
			if direction != Constants.Direction.UP:
				direction_next = new_direction
				
		Constants.Direction.LEFT:
			if direction != Constants.Direction.RIGHT:
				direction_next = new_direction
				
		Constants.Direction.RIGHT:
			if direction != Constants.Direction.LEFT:
				direction_next = new_direction

func move() -> Constants.MoveResult:
	direction = direction_next
	var new_head := body[0] + get_direction_vector()
	
	if is_out_of_bounds(new_head):
		return Constants.MoveResult.HIT_WALL
		
	if is_self_collision(new_head):
		return Constants.MoveResult.HIT_SELF
	
	last_tail_position = body.back()
	
	body.push_front(new_head)
	body.pop_back()
	
	queue_redraw()
	return Constants.MoveResult.MOVED
	
func get_head_cell() -> Vector2i:
	return body.front()
	
func grow() -> void:
	body.push_back(last_tail_position)
	queue_redraw()

func occupies_cell(cell: Vector2i) -> bool:
	return body.has(cell)
	
func get_body_cells() -> Array[Vector2i]:
	return body.duplicate()

func get_direction_vector() -> Vector2i:
	match direction:
		Constants.Direction.UP:
			return Vector2i.UP
			
		Constants.Direction.DOWN:
			return Vector2i.DOWN
			
		Constants.Direction.LEFT:
			return Vector2i.LEFT
			
		Constants.Direction.RIGHT:
			return Vector2i.RIGHT
			
		_:
			return Vector2i.ZERO

func is_out_of_bounds(cell: Vector2i) -> bool:
	return (
		cell.x < 0
		or cell.x >= Constants.GRID_WIDTH
		or cell.y < 0
		or cell.y >= Constants.GRID_HEIGHT
	)

func is_self_collision(cell: Vector2i) -> bool:
	for i in range(body.size() - 1):
		if body[i] == cell:
			return true;
			
	return false
