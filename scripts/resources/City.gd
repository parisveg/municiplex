extends Grid

class_name City

@export var buildings : Array[Building] = []


func verify_placement(selection : Vector2i) -> bool:
	return not grid[selection.x][selection.y] is Resource

func add_building(building : Building):
	if verify_placement(building.grid_position):
		grid[building.grid_position.x][building.grid_position.y] = building
		building.set_city(self)
		buildings.append(building)
	else:
		push_error("Buildings cannot overlap")
		print("Buildings cannot overlap " , building.grid_position)

func update():
	reset_grid()
	for building_data in buildings:
		if grid[building_data.grid_position.x][building_data.grid_position.y] is Resource:
			print("BUILDING OVERLAP ," , building_data.grid_position)
		else:
			grid[building_data.grid_position.x][building_data.grid_position.y] = building_data
		
		building_data.update()
