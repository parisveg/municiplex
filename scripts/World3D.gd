extends Node3D

@export var Sunlight : Light3D
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	WorldInfo.sky_color = $WorldEnvironment.environment.background_color
	WorldInfo.light_color = Sunlight.light_color
