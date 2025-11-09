extends Control

@export var building : Building : set = set_building
var building_angle = 0

signal pressed

func set_building(new : Building):
	for c in $SubViewportContainer/World/Building.get_children():
		c.queue_free()
	building = new
	if building:
		$SubViewportContainer/World/Building.add_child(building.instantiate())

func _process(delta: float) -> void:
	var BuildingContainer = $SubViewportContainer/World/Building
	for c : Node3D in BuildingContainer.get_children():
		c.rotation.y = building_angle
		building_angle += 0.01

func _ready() -> void:
	pass
