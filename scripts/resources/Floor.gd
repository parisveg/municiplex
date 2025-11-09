extends Grid

class_name Floor

enum FLOOR_TYPE {TILE , WOOD , CARPET}

const FLOOR_MATERIALS = {
	FLOOR_TYPE.TILE : preload("res://resources/materials/Tile.tres"),
	FLOOR_TYPE.WOOD : preload("res://resources/materials/Wood.tres"),
	FLOOR_TYPE.CARPET : preload("res://resources/materials/Carpet.tres"),
}

const MULTICOLOR_FLOORS = [FLOOR_TYPE.CARPET]

@export var items : Array = [Block]
@export var floor_layout :Array[Array]


class floor_data:
	@export var type : FLOOR_TYPE = FLOOR_TYPE.WOOD
	@export var color : Color = Color(1,1,1)

func verify_placement(selection : Vector2i) -> bool:
	return not grid[selection.x][selection.y] is Resource

func update():
	floor_layout = []
	for x in range(size):
		floor_layout.append([])
		for y in range(size):
			floor_layout[x].append(floor_data.new())

func instantiate():
	var scene = null
	return scene
