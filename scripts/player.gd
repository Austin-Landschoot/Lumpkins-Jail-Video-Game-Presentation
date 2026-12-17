extends Node2D

@export var speed := 80.0
<<<<<<< HEAD
@onready var character_sprite = $AnimatedSprite2D
=======
@onready var character_sprite : AnimatedSprite2D = $AnimatedSprite2D
>>>>>>> c715bd85b1bd7c6488e19447736b2c441df3da7b
var is_walking = false

func _process(delta: float) -> void:
	var input_dir = Input.get_vector("left", "right", "up", "down")
	var is_sprite_loaded = character_sprite != null
	
	if input_dir == Vector2.ZERO:
		if is_walking:
<<<<<<< HEAD
			if is_sprite_loaded:
				character_sprite.stop()
			is_walking = false
=======
			if (is_sprite_loaded):
			# Handle walking down differently; all other animations can just be stopped
				if (character_sprite.animation == "walking_down"):
					character_sprite.play("walking_down_rest") 
				else:
					character_sprite.stop()
		is_walking = false
>>>>>>> c715bd85b1bd7c6488e19447736b2c441df3da7b
		return

	is_walking = true
	position += input_dir * speed * delta
	
	if not is_sprite_loaded:
		return
<<<<<<< HEAD

=======
		
>>>>>>> c715bd85b1bd7c6488e19447736b2c441df3da7b
	if input_dir.x != 0 and input_dir.y != 0:
		character_sprite.flip_h = input_dir.x > 0
		if input_dir.y > 0 and input_dir.x > 0:
			character_sprite.play("walking_horizontal_animated_f")
		elif input_dir.y > 0 and input_dir.x < 0:
<<<<<<< HEAD
			character_sprite.play("walking.horizontal_animated_p")
=======
			character_sprite.play("walking.horizontal_animated_f")
>>>>>>> c715bd85b1bd7c6488e19447736b2c441df3da7b
		if input_dir.y < 0:
			character_sprite.play("walking_up")
			
	elif input_dir.y != 0:
		character_sprite.flip_h = false
		character_sprite.play("walking_down" if input_dir.y > 0 else "walking_up")
		
	elif input_dir.x != 0:
		character_sprite.flip_h = input_dir.x > 0
		character_sprite.play("walking_horizontal_animated_f")
