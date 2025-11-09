extends Resource

class_name Building

enum TYPE {REAL_TOWER , RED_APARTMENT , SKYSCRAPER , SINGLE_FLOOR_BRICK}
const BUILDING_SCENES : Dictionary[int , PackedScene] = {
	TYPE.REAL_TOWER : preload("res://scenes/buildings/RealTower.tscn"),
	TYPE.RED_APARTMENT : preload("res://scenes/buildings/Apartment.tscn"),
	TYPE.SKYSCRAPER : preload("res://scenes/buildings/Skyscraper.tscn"),
	TYPE.SINGLE_FLOOR_BRICK : preload("res://scenes/buildings/SingleFloorBrick.tscn"),
}

@export var type : TYPE
@export var grid_position : Vector2i = -Vector2i.ONE
@export var layout : Array[Floor]

@export var current_floor : int = 0

func set_city(city : City):
	pass

func update():
	pass

func get_current_floor():
	layout[current_floor].update()
	return layout[current_floor]

func instantiate():
	var scene = BUILDING_SCENES[type].instantiate()
	return scene
