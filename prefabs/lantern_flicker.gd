extends PointLight2D

@export var base_scale := 3.0 # Light size
@export var flicker_amount := 0 # How much the light flickers
var fuel := 0.1  # 1.0 = full, 0.0 = out

func _process(_delta):
	var flicker = randf_range(-flicker_amount, flicker_amount)
	texture_scale = (base_scale * lerp(0.3, 1.0, fuel)) + flicker
	energy = lerp(0.2, 1.2, fuel)
