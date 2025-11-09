@tool
extends RichTextLabel

@export var scroll_bar_thickness = 20 : set = set_thickness
# Called when the node enters the scene tree for the first time.
func set_thickness(new) -> void:
	scroll_bar_thickness = new
	get_v_scroll_bar().custom_minimum_size.x = scroll_bar_thickness
