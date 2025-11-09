extends SubViewport

class_name  InfrastructureViewport

@export var index : int = -1 : set = set_index
@export var category := Infrastructure.Categories.WATER
var random_target := Vector2()

func set_index(new):
	if index == -1:
		index = new
	else:
		push_warning("Attempt to overwrite index")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	while is_inside_tree():
		random_target = Vector2(randi() % 1280 , randi() % 720)
		await get_tree().create_timer(1.5 + randf()).timeout


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var pos = get_viewport().get_mouse_position() if Infrastructure.active_index == index else random_target
	$Background.position = $Background.position.lerp(pos , 0.05)
