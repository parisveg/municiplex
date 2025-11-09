extends Node3D
@onready var _camera := get_node("Camera3D") as Camera3D
@export var mouse_sensitivity = Vector2()
@export var tilt_limit = deg_to_rad(20)
@export var rotate_speed = 1

@onready var zoom = $Camera3D.size

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		if Input.is_mouse_button_pressed(MOUSE_BUTTON_RIGHT):
			rotation.x -= event.relative.y / get_viewport().size.x * mouse_sensitivity.y
			# Prevent the camera from rotating too far up or down.
			rotation.x = clampf(rotation.x, -tilt_limit, tilt_limit)
			rotation.y -= event.relative.x / get_viewport().size.y * mouse_sensitivity.x

func _physics_process(delta: float) -> void:
	var input_dir := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	rotation.y -= input_dir.x * delta * rotate_speed

func _process(delta: float) -> void:
	$Camera3D.size = zoom * Settings.zoom
