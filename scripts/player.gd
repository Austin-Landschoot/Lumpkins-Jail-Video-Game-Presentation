extends Node2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var input_dir = Input.get_vector("left", "right", "down", "up")
	if (input_dir != Vector2.ZERO):
		var distance_vec = input_dir * delta;
		position  += distance_vec
	pass
