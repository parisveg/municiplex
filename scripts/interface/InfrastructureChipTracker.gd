extends Control

@export var category := Infrastructure.Categories.WATER : set = set_category

var chip_count := 0.0

func set_category(new):
	category = new
	if not is_node_ready():
		await ready
	$TextureRect.texture = Infrastructure.InfrastructureIcons[category]
	update_chip_count(category , chip_count)

func update_chip_count(chip_category : Infrastructure.Categories , chips : float):
	if category == chip_category:
		chip_count = chips
		$Label.text = str(int(chips))

func _ready() -> void:
	update_chip_count(category , Infrastructure.get_chips(category))
	Infrastructure.chips_changed.connect(update_chip_count)
	
	if $TextureRect.texture == preload("res://interface/ninepatch/TVBorderWhite.png"):
		$TextureRect.self_modulate = Infrastructure.InfrastructureColors[category]
