extends PointLight2D

@export var base_scale := 6.0 # Light size
@export var flicker_amount := 0.25 # How much the light flickers
var fuel := 1.0  # 1.0 = full, 0.0 = out

func _process(delta):
	var flicker = randf_range(-flicker_amount, flicker_amount)
	texture_scale = (base_scale * lerp(0.3, 1.0, fuel)) + flicker
	energy = lerp(0.2, 1.2, fuel)
