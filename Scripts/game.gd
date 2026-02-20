class_name Game extends Node2D

const CELL_SIZE = 40
const GRID_WIDTH = 28
const GRID_HEIGHT = 19
@export var snake : Snake
var apple = preload("res://Scenes/apple.tscn")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	snake.spawn_apple.connect(spawnApples)
	spawnApples()
	randomize()
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func spawnApples() -> Apple:
	var obj = apple.instantiate()
	var xPos = randi_range(0, GRID_WIDTH - 1)
	var yPos = randi_range(0, GRID_HEIGHT - 1)
	obj.global_position = Vector2(xPos, yPos) * CELL_SIZE
	add_child(obj)
	return obj
