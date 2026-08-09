class_name GameController
extends Node2D

@export var snake: Snake
@export var food: Food
@export var move_timer: Timer
@export var game_over_label: Label
@export var score_label: Label
@export var restart_button: Button

var is_game_over := false
var score: int = 0

func _on_timer_timeout() -> void:
	if is_game_over:
		return
		
	var move_result := snake.move()
	
	if move_result != Constants.MoveResult.MOVED:
		game_over()
		return
	
	if snake.get_head_cell() == food.cell:
		snake.grow()
		
		score += 1
		update_score_label()
		
		food.respawn(snake.get_body_cells());

func _ready() -> void:
	food.respawn(snake.get_body_cells());
	
	game_over_label.hide()
	restart_button.hide()
	
	update_score_label()

func game_over() -> void:
	is_game_over = true
	
	move_timer.stop()
	
	game_over_label.show()
	restart_button.show()
	
	print("Game Over")

func update_score_label() -> void:
	score_label.text = "Score: %d" % score


func _on_restart_button_pressed() -> void:
	get_tree().reload_current_scene()

func _on_up_button_button_down() -> void:
	snake.request_direction(Constants.Direction.UP)


func _on_down_button_button_down() -> void:
	snake.request_direction(Constants.Direction.DOWN)


func _on_left_button_button_down() -> void:
	snake.request_direction(Constants.Direction.LEFT)

func _on_right_button_button_down() -> void:
	snake.request_direction(Constants.Direction.RIGHT)
