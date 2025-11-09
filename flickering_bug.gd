extends Node2D

var texture = preload("res://textures/Drop.png")

var ids = []
var i = 0
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if ids.size() > 20:
		RenderingServer.free_rid(ids.pop_front())
	var visual_rid = RenderingServer.canvas_item_create()
	RenderingServer.canvas_item_set_parent(visual_rid , get_world_2d().get_canvas())
	RenderingServer.canvas_item_set_transform(visual_rid , Transform2D(0 , Vector2(randi() % 1280 , randi() % 720)))
	RenderingServer.canvas_item_add_texture_rect(visual_rid , Rect2(-64,-64,128,128) , texture.get_rid())
	RenderingServer.canvas_item_set_material(visual_rid , $Drop.material.get_rid())
	RenderingServer.canvas_item_set_z_index(visual_rid , i)
	ids.append(visual_rid)
	print(ids.size())
	i += 1
