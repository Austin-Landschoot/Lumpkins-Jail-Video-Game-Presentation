extends Node2D

# floor(0,0) wall(1,0) cobble(2,0) bars(3,0)
const TILES := {".": Vector2i(0,0), "#": Vector2i(1,0), "c": Vector2i(2,0), "|": Vector2i(3,0)}
const MARKERS := "SLDTWQEXkhgl"
const WALL := Vector2i(1, 0)
const BARS := Vector2i(3, 0)
const BARS_BLOCK_LIGHT := false

const MAP_PATHS := ["res://maps/jail_ground2.txt", "res://maps/jail_ground.txt"]
const LANTERN_SCENE := preload("res://prefabs/lantern.tscn")

@onready var layer: TileMapLayer = $TileMapLayer

func _ready() -> void:
	_setup_solid_tiles()
	_paint_map()

func _setup_solid_tiles() -> void:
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
		if BARS_BLOCK_LIGHT:
			var occ := OccluderPolygon2D.new()
			occ.polygon = square
			data.set_occluder(0, occ)

func _map_path() -> String:
	for p in MAP_PATHS:
		if FileAccess.file_exists(p):
			return p
	push_error("No map file found. Expected one of: %s" % str(MAP_PATHS))
	return ""

func _paint_map() -> void:
	var path := _map_path()
	if path == "":
		return
	var rows := FileAccess.get_file_as_string(path).split("\n")
	var player := get_parent().get_node_or_null("Player")
	for y in rows.size():
		for x in rows[y].length():
			var ch := rows[y][x]
			var cell := Vector2i(x, y)
			if TILES.has(ch):
				layer.set_cell(cell, 0, TILES[ch])
			elif ch in MARKERS:
				layer.set_cell(cell, 0, TILES["c"] if ch == "X" else TILES["."])
				var pos := layer.map_to_local(cell)
				if ch == "S" and player:
					player.global_position = pos
				elif ch == "l":
					var lantern := LANTERN_SCENE.instantiate()
					add_child(lantern)
					lantern.position = pos
				else:
					print(ch, " marker at ", pos)
