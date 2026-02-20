class_name Snake extends Node2D
const CELL_SIZE = 40
const GRID_WIDTH = 28
const GRID_HEIGHT = 19
var is_moving := false
@export var speed : float
var last_pos
var snake_body = preload("res://Scenes/SnakeBody.tscn")
var inputs = {"right": Vector2.RIGHT,
			"left": Vector2.LEFT,
			"up": Vector2.UP,
			"down": Vector2.DOWN}
