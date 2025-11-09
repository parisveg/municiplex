extends Resource

class_name Grid

@export var size = 4
var grid : Array = []


func get_grid(duplicate=false) -> Array:
	if duplicate:
		return grid.duplicate(true)
	else:
		return grid
	
func reset_grid():
	grid = []
	grid.resize(size)
	for x in range(size):
		grid[x] = []
		grid[x].resize(size)

func _init() -> void:
	reset_grid()
