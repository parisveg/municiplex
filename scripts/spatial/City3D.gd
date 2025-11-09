extends Node3D

@export var city : City

@onready var GridPicker = $GridPicker

var grid_cache = []
var instance_grid = []

func _ready():
	grid_cache = city.get_grid()
	for i in range(city.size):
		var arr = []
		instance_grid.append(arr)
		arr.resize(city.size)
	update()

func update():
	city.update()
	grid_cache = city.get_grid()
	for x in range(city.size):
		for y in range(city.size):
			var building_data = grid_cache[x][y]
			if building_data and not instance_grid[x][y]:
				var building = building_data.instantiate()
				instance_grid[x][y] = building
				add_child(building)
				building.global_position = GridPicker.grid_to_global(building_data.grid_position)
			elif not building_data and instance_grid[x][y]:
				instance_grid[x][y].queue_free()
				instance_grid[x][y] = null
