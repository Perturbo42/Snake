class_name SnakeBody extends Snake
var parent_segment : Snake

func _ready() -> void:
	speed = 0.35
	pass # Replace with function body.
	
func _process(delta: float) -> void:
	if parent_segment:
		move_to_parent()

func move_to_parent():
	if is_moving: return
	is_moving = true
	last_pos = global_position
	var target_pos = parent_segment.last_pos
	var tween = create_tween()
	tween.tween_property(self, "global_position", target_pos, speed)\
		.set_trans(Tween.TRANS_LINEAR)\
		.set_ease(Tween.EASE_IN_OUT)
	tween.finished.connect(func(): is_moving = false)
