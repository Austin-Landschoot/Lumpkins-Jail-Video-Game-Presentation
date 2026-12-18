extends Node2D

@onready var light : PointLight2D = $PointLight2D
@onready var lantern_sprite : AnimatedSprite2D = $AnimatedSprite2D

@export var light_base_scale := 3.0
@export var light_flicker_amount := 0.1
@export var fuel_loss_delay := 20
@export var fuel_loss_amount := 0.05
var fuel := 1.0  # 1.0 = full, 0.0 = out

var time_accumulated = 0;
func _ready() -> void:
	if (lantern_sprite == null):
		return
		
	lantern_sprite.play("lantern_full" if fuel > 0  else "lantern_dark") 

func _process(delta):
	time_accumulated += delta
	if time_accumulated >= fuel_loss_delay:
		time_accumulated = 0.0
		fuel = maxf(fuel - fuel_loss_amount, 0.0)   # clamp so it can't go negative
	
	var flicker := randf_range(-light_flicker_amount, light_flicker_amount)

	light.texture_scale = light_base_scale * smoothstep(0.3,1.0, lerpf(0.3, 1.0, fuel)) + flicker
	light.energy = smoothstep(0.2, 1.2,lerpf(0.2, 1.2, fuel))
	
	_sync_animation(fuel)

func _sync_animation(f: float) -> void:
	var target := "lantern_full"
	if f <= 0.0:
		target = "lantern_dark"
	elif f < 0.6:
		target = "lantern_dim"

	if lantern_sprite.animation == target:
		return

	# Preserve the phase of the animation across the switch
	var old_anim := lantern_sprite.animation
	var old_count := lantern_sprite.sprite_frames.get_frame_count(old_anim)
	var new_count := lantern_sprite.sprite_frames.get_frame_count(target)
	var t := float(lantern_sprite.frame) / maxf(float(old_count - 1), 1.0)

	lantern_sprite.play(target)
	lantern_sprite.frame = int(round(t * float(new_count - 1)))

# Connected in lantern.tscn (Area2D.input_event). Placeholder until relighting is built.
func _on_lantern_input_event(_viewport: Node, _event: InputEvent, _shape_idx: int) -> void:
	pass
