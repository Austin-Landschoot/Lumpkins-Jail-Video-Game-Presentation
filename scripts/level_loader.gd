extends Node2D

# floor(0,0) wall(1,0) cobble(2,0) bars(3,0)
const TILES := {".": Vector2i(0,0), "#": Vector2i(1,0), "c": Vector2i(2,0), "|": Vector2i(3,0)}
const MARKERS := "SLDTWQEXkhgl"
const WALL := Vector2i(1, 0)
const BARS := Vector2i(3, 0)
const BARS_BLOCK_LIGHT := false

@onready var layer: TileMapLayer = $TileMapLayer

func _ready():
	_setup_solid_tiles()
	_paint_map()
	_limit_camera()

func _setup_solid_tiles():
	var ts: TileSet = layer.tile_set
	if ts.get_physics_layers_count() == 0:
		ts.add_physics_layer()
	if ts.get_occlusion_layers_count() == 0:
		ts.add_occlusion_layer()
	var src := ts.get_source(0) as TileSetAtlasSource
	var h := Vector2(ts.tile_size) / 2.0
	var square := PackedVector2Array([
		Vector2(-h.x, -h.y), Vector2(h.x, -h.y), Vector2(h.x, h.y), Vector2(-h.x, h.y)])
	for coords in [WALL, BARS]:
		var data := src.get_tile_data(coords, 0)
		if data.get_collision_polygons_count(0) == 0:
			data.add_collision_polygon(0)
			data.set_collision_polygon_points(0, 0, square)
		if coords == WALL or BARS_BLOCK_LIGHT:
			var occ := OccluderPolygon2D.new()
			occ.polygon = square
			data.set_occluder(0, occ)

func _paint_map():
	var rows := FileAccess.get_file_as_string("res://maps/jail_ground2.txt").split("\n")
	for y in rows.size():
		for x in rows[y].length():
			var ch := rows[y][x]
			var cell := Vector2i(x, y)
			if TILES.has(ch):
				layer.set_cell(cell, 0, TILES[ch])
			elif ch in MARKERS:
				layer.set_cell(cell, 0, TILES["c"] if ch == "X" else TILES["."])
				print(ch, " marker at ", layer.map_to_local(cell))

func _limit_camera():
	var cam := get_viewport().get_camera_2d()
	if cam == null:
		return
	var r := layer.get_used_rect()
	var t := layer.tile_set.tile_size
	cam.limit_left = r.position.x * t.x
	cam.limit_top = r.position.y * t.y
	cam.limit_right = r.end.x * t.x
	cam.limit_bottom = r.end.y * t.y
