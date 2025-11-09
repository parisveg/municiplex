extends Node2D

class_name ItemSpawner

@export var item_callback : Callable : set = set_item_callback
@export var spawn_area : Vector2 = Vector2(1280/2,1)


class body:
	@export var body_rid : RID
	@export var visual_rid : RID
	@export var destroy : Callable

func set_item_callback(new):
	item_callback = new

func create_item():
	var body_rid = PhysicsServer2D.body_create()
	var visual_rid = RenderingServer.canvas_item_create()
	var body_position = Vector2(randi() % int(spawn_area.x) - (spawn_area.x / 2) , randi() % int(spawn_area.y))
	PhysicsServer2D.body_set_state(body_rid , PhysicsServer2D.BodyState.BODY_STATE_TRANSFORM , transform.translated(body_position))
	RenderingServer.canvas_item_set_parent(visual_rid , get_world_2d().canvas)
	#print("creating item #" , bodies.size())
	if item_callback:
		item_callback.call(body_rid , visual_rid)
	
