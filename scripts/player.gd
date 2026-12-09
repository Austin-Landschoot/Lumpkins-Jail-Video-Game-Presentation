extends Node2D

@export var speed := 80.0
@onready var character_sprite : AnimatedSprite2D = $AnimatedSprite2D
var is_walking = false

func _process(delta: float) -> void:
	var input_dir = Input.get_vector("left", "right", "up", "down")
	var is_sprite_loaded = character_sprite != null
	
	if input_dir == Vector2.ZERO:
		if is_walking:
			if (is_sprite_loaded):
			# Handle walking down differently; all other animations can just be stopped
				if (character_sprite.animation == "walking_down"):
					character_sprite.play("walking_down_rest") 
				else:
					character_sprite.stop()
		is_walking = false
		return

	is_walking = true
	position += input_dir * speed * delta
	
	if not is_sprite_loaded:
		return
		
	if input_dir.x != 0 and input_dir.y != 0:
		character_sprite.flip_h = input_dir.x > 0
		if input_dir.y > 0 and input_dir.x > 0:
			character_sprite.play("walking_horizontal_animated_f")
		elif input_dir.y > 0 and input_dir.x < 0:
			character_sprite.play("walking.horizontal_animated_f")
		if input_dir.y < 0:
			character_sprite.play("walking_up")
			
	elif input_dir.y != 0:
		character_sprite.flip_h = false
		character_sprite.play("walking_down" if input_dir.y > 0 else "walking_up")
		
	elif input_dir.x != 0:
		character_sprite.flip_h = input_dir.x > 0
		character_sprite.play("walking_horizontal_animated_f")
