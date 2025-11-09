extends Resource

class_name Block

enum BLOCK_TYPES {WALLS , DOOR}

const BLOCK_MODELS = {}

@export var position : Vector2i
@export var rotation : float

@export var color : Color
@export var sub_colors : Array[Color]


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
