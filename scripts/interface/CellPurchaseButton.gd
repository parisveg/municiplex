extends Control

@export var type := Infrastructure.InfrastructureType.WATER_FILTERING

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Button.pressed.connect(buy)
	$TextureRect.texture = Infrastructure.InfrastructureThumbnails[type]


# Called every frame. 'delta' is the elapsed time since the previous frame.
func update():
	pass

func buy():
	Infrastructure.buy_infrastructure(type)
