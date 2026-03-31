@tool
extends Node
class_name WalkerGenerator

const TILE_DATA: Dictionary = {
	"grass": {
		"source_id": 0,
		"atlas_coordinates": Vector2(0,0)
	},
	"dirt": {
		"source_id": 0,
		"atlas_coordinates": Vector2(1,0)
	},
	"stone": {
		"source_id": 0,
		"atlas_coordinates": Vector2(2,0)
	},
	"rock": {
		"source_id": 0,
		"atlas_coordinates": Vector2(3,0)
	},
	"moss": {
		"source_id": 0,
		"atlas_coordinates": Vector2(1,1)
	},
	"sand": {
		"source_id": 0,
		"atlas_coordinates": Vector2(0,1)
	}
}

@export var tilemap_layer: TileMapLayer

@export var generation_seed: int = 0
@export var randomize_seed: bool = true
@export var map_dimensions: Vector2i = Vector2i(40,40)
@export var total_steps: int = 600
@export var boundary_padding: int = 4
@export_tool_button("Generate Map") var map_generation_button = generate_map
func _ready() -> void:
	generate_map()

func generate_map():
	if randomize_seed:
		generation_seed = randi()
	seed(generation_seed)
	
	tilemap_layer.clear()
	draw_tile_rectangle(map_dimensions, TILE_DATA.rock.source_id, TILE_DATA.rock.atlas_coordinates)
	draw_walker_generation(map_dimensions, boundary_padding,
	TILE_DATA.dirt.source_id, TILE_DATA.dirt.atlas_coordinates)

func draw_tile_rectangle(dimensions: Vector2i, source_id: int, atlas_coordinates: Vector2i) -> void:
	for x in range(dimensions.x):
		for y in range(dimensions.y):
			tilemap_layer.set_cell(Vector2(x,y), source_id, atlas_coordinates)

func draw_walker_generation(dimensions: Vector2i, padding: int, 
source_id: int, atlas_coordinates: Vector2i) -> void:
	var directions: Array = [Vector2.LEFT, Vector2.UP, Vector2.RIGHT, Vector2.DOWN]
	var current_position: Vector2i = Vector2i(floor(dimensions.x / 2.0), floor(dimensions.y / 2.0))
	var bounds: Rect2i = Rect2i(0,0, dimensions.x, dimensions.y)
	
	for side in [SIDE_LEFT, SIDE_TOP, SIDE_RIGHT, SIDE_BOTTOM]:
		bounds = bounds.grow_side(side, -padding)
	
	for i in range(total_steps):
		if bounds.has_point(current_position):
			tilemap_layer.set_cell(current_position, source_id, atlas_coordinates)
			
		var move_directions: Vector2i = directions.pick_random()
		var next_position: Vector2i = current_position + move_directions
		
		if bounds.has_point(next_position):
			current_position = next_position
		else:
			directions.shuffle()
			for d: Vector2i in directions:
				if bounds.has_point(current_position + d):
					current_position += d
					break
