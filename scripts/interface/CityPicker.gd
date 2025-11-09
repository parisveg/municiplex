extends TextureRect

@export var city : City
var last_position = -Vector2i.ONE

signal selected_building_changed

func set_selected_tile(x,y):
	
	if last_position != Vector2i(x,y):
		$SelectionMarker.visible = true
		$SelectionMarker.position = Vector2(x,y) * 32
		selected_building_changed.emit(city.grid[x][y])
	else:
		$SelectionMarker.visible = false
		last_position = -Vector2i.ONE
		selected_building_changed.emit()

func update():
	city.update()
	var grid = city.get_grid()
	size = Vector2.ONE * (city.size * 32)
	
	for c in $OcuppiedTiles.get_children():
		c.queue_free()
	
	for x in city.size:
		for y in city.size:
			if grid[x][y] is Resource:
				var new_button = TextureButton.new()
				$OcuppiedTiles.add_child(new_button)
				new_button.position = Vector2(x,y) * 32
				new_button.texture_normal = preload("res://interface/MapTileOccupied.png")
				new_button.pressed.connect(set_selected_tile.bind(x,y))

func _ready():
	update()
