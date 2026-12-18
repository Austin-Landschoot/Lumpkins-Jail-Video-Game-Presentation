extends CharacterBody2D

@export var speed := 80.0
@onready var character_sprite: AnimatedSprite2D = $AnimatedSprite2D
var is_walking := false

func _physics_process(_delta: float) -> void:
	var input_dir := Input.get_vector("left", "right", "up", "down")
	velocity = input_dir * speed
	move_and_slide()   # slides along walls/bars instead of walking through them

	if input_dir == Vector2.ZERO:
		if is_walking:
			is_walking = false
			# Walking down has a dedicated rest pose; other directions just stop
			if character_sprite.animation == "walking_down":
				character_sprite.play("walking_down_rest")
			else:
				character_sprite.stop()
		return

	is_walking = true
	if input_dir.y < 0:
		character_sprite.flip_h = false
		character_sprite.play("walking_up")
	elif input_dir.x != 0:
		# the left-facing sheet is flipped for moving right
		character_sprite.flip_h = input_dir.x > 0
		character_sprite.play("walking_horizontal_animated_f")
	else:
		character_sprite.flip_h = false
		character_sprite.play("walking_down")
