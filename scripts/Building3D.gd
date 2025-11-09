extends Node3D

@export var building : Building

@onready var GridPicker = $GridPicker

var layout_cache = [] #Array of floor items
var tile_cache = [] #Matrix of tiles

var layout_nodes = []
var tile_nodes = []

var floor_mesh = PlaneMesh.new()
var current_floor
func _ready():
	floor_mesh.size = Vector2(GridPicker.CELL_SIZE , GridPicker.CELL_SIZE)
	current_floor = building.get_current_floor()
	layout_cache = current_floor.items
	tile_cache = current_floor.floor_layout
	GridPicker.grid_size = current_floor.size
	for x in range(current_floor.size):
		var arr2 = []
		tile_nodes.append(arr2)
		arr2.resize(current_floor.size)
	update()

func update_floor(x,y):
	var floor_data = tile_cache[x][y]
	var tile_exists = tile_nodes[x].has(y)
	if floor_data and not tile_exists:
		var new_floor = MeshInstance3D.new()
		new_floor.mesh = floor_mesh
		new_floor.material_override = Floor.FLOOR_MATERIALS[floor_data.type].duplicate()
		new_floor.material_override.albedo_color = floor_data.color
		new_floor.material_override.uv1_offset = Vector3((randi() % 4) / 4.0 , (randi() % 4) / 4.0 , 0)
		$Floor.add_child(new_floor)
		new_floor.global_position = GridPicker.grid_to_global(Vector2i(x,y))
		tile_nodes[x][y] = new_floor

func update():
	for x in range(current_floor.size):
		for y in range(current_floor.size):
			update_floor(x,y)
	
	for block in layout_nodes:
		block.queue_free()
	for block_data in layout_cache:
		var new_block = block_data.instantiate()
		$Floor.add_child(new_block)
		new_block.global_position = GridPicker.grid_to_global(block_data.grid_position)
