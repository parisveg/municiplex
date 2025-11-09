extends Node

@export var sky_color : Color = Color(1,1,1) : set = set_sky_color
@export var light_color : Color = Color(1,1,1) : set = set_light_color

@export var active_city : Resource
@export var active_building : Resource

signal sky_tint_changed
signal sky_light_changed

# Called when the node enters the scene tree for the first time.
func set_sky_color(new) -> void:
	sky_color = new
	for n in get_tree().get_nodes_in_group("SkyTinted"):
		n.self_modulate = sky_color
	sky_tint_changed.emit(new)

func set_light_color(new) -> void:
	light_color = new
	sky_light_changed.emit(new)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
