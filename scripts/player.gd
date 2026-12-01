extends Node2D

@onready var character_sprite = $AnimatedSprite2D
var is_walking = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var input_dir = Input.get_vector("left", "right", "down", "up")
	var is_sprite_loaded = character_sprite != null
	if (is_walking && input_dir == Vector2.ZERO):
		if (is_sprite_loaded):
			character_sprite.stop()
		is_walking = false
	elif (input_dir != Vector2.ZERO):
		is_walking = true
		var distance_vec = input_dir * delta
		position  += distance_vec
		
		if (!is_sprite_loaded):
			return
			
		if (input_dir.y != 0):
			character_sprite.play("walking_up" if input_dir.y > 0 else "walking_down")
		
		if (input_dir.x != 0):
			character_sprite.flip_h = input_dir.x > 0 # Since the sprite is already facing left
			character_sprite.play("walking_horizontal_animated_f")
		  	
	pass
