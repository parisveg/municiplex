@tool
extends Node3D

@export var grid_size : int = 5 : set = set_grid_size
@export var hover_position : Vector2i = Vector2i()
@export var hover_rect : Rect2i = Rect2i()
@onready var Area = $Area
@export var selection_building : Node3D
var grid = []
var area_list = []
var last_position = Vector3.ZERO

@export var CELL_SIZE = 2

signal hover_position_changed
signal active_position_changed

func set_grid_size(new):
	grid_size = new
	update_areas()

func set_hover_position(new):
	hover_position = new
	hover_position_changed.emit(new)

func get_offset():
	return (grid_size -1  ) * CELL_SIZE * 0.5 

func clear_hover_position(new):
	if hover_position == new:
		set_hover_position(-Vector2i.ONE)

func grid_to_global(grid_position : Vector2i) -> Vector3:
	var xz_vector = Vector2(grid_position * CELL_SIZE)
	var offset = get_offset()
	return global_position + Vector3(xz_vector.x - offset, 0 , xz_vector.y - offset)

func get_selection_world_position() -> Vector3:
	if hover_position != - Vector2i.ONE:
		last_position = grid_to_global(hover_position)
	
	return last_position
	
# Called when the node enters the scene tree for the first time.
func update_areas() -> void:
	if not is_node_ready():
		await ready
	for a in area_list:
		if is_instance_valid(a):
			a.free()
	area_list = []
	var offset = get_offset()
	for x in range(grid_size):
		var column : Array[Area3D] = []
		column.resize(grid_size)
		grid.append(column)
		for y in range(grid_size):
			column[y] = Area.duplicate()
			add_child(column[y])
			column[y].name = str(x)+"x"+str(y)
			column[y].position = grid_to_global(Vector2i(x,y))
			area_list.append(column[y])
			column[y].mouse_entered.connect(set_hover_position.bind(Vector2i(x,y)))
			column[y].mouse_exited.connect(clear_hover_position.bind(Vector2i(x,y)))


func _ready() -> void:
	update_areas()

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var closest_cell
	var closest_distance = 4
	for cell in area_list:
		var mouse_position = get_viewport().get_camera_3d().project_ray_origin(get_viewport().get_mouse_position())
		if (mouse_position - cell.global_position).length() < closest_distance:
			closest_distance = (mouse_position - cell.global_position)
			closest_cell = cell
	if is_instance_valid(selection_building):
		selection_building.global_position = selection_building.global_position.lerp(get_selection_world_position() , 0.5)
	#print(hover_position)
