extends ItemSpawner

@export var spawn_frequency : float = 1
@export var trash_period : int = 2
@export var trash_health : int = 2
@export var frequency_increase : float = 0.2

var drop_texture = preload("res://textures/Drop.png")
var trash_texture = preload("res://textures/Trash.png")
var trash_clear_texture = preload("res://textures/TrashDeath.png")

@onready var space_rid = get_world_2d().space
@onready var start_frequency = spawn_frequency

var active_bodies = []

var objects_to_spawn = 0

func drop_init(body_rid , visual_rid):
	var is_rock = randi() % trash_period == 0
	var health_info = [trash_health]
	var shape_rid = PhysicsServer2D.circle_shape_create()
	
	PhysicsServer2D.shape_set_data(shape_rid , 37)
	PhysicsServer2D.body_add_shape(body_rid , shape_rid , Transform2D(0 , Vector2(0,30)))
	PhysicsServer2D.body_set_space(body_rid , space_rid)
	PhysicsServer2D.body_set_mode(body_rid  , PhysicsServer2D.BODY_MODE_RIGID)
	PhysicsServer2D.body_set_omit_force_integration(body_rid , false)
	PhysicsServer2D.body_set_continuous_collision_detection_mode(body_rid, PhysicsServer2D.CCDMode.CCD_MODE_CAST_SHAPE);
	PhysicsServer2D.body_set_param(body_rid , PhysicsServer2D.BODY_PARAM_BOUNCE , 1.0)
	PhysicsServer2D.body_set_max_contacts_reported(body_rid , 1)	
	PhysicsServer2D.body_set_collision_layer(body_rid , 1 if is_rock else 0)
	PhysicsServer2D.body_set_collision_mask(body_rid , 2 if is_rock else 0)
	PhysicsServer2D.body_set_constant_force(body_rid , Vector2(0,980))
	
	RenderingServer.canvas_item_set_transform(visual_rid , Transform2D(0 , Vector2(640,-360)))
	RenderingServer.canvas_item_add_texture_rect(visual_rid , Rect2(-64, -64 , 128, 128) , trash_texture.get_rid() if is_rock else drop_texture.get_rid())
	RenderingServer.canvas_item_set_material(visual_rid , $Trash.material.get_rid() if is_rock else $Drop.material.get_rid())
	RenderingServer.canvas_item_set_z_index(visual_rid , randi() % 50 + 1)
	var state_callback = func(state : PhysicsDirectBodyState2D):
		var body_trans = PhysicsServer2D.body_get_state(body_rid , PhysicsServer2D.BodyState.BODY_STATE_TRANSFORM)
		var body_velocity = PhysicsServer2D.body_get_state(body_rid, PhysicsServer2D.BODY_STATE_LINEAR_VELOCITY)
		var perp = Vector2(-body_velocity.y, body_velocity.x).normalized()
		var perpendicular_angle = perp.angle() + deg_to_rad(180)
		if body_velocity.length_squared() > 10:
			RenderingServer.canvas_item_set_transform(visual_rid , Transform2D(perpendicular_angle , body_trans.origin))
		if state.get_contact_count() > 0:
			health_info[0] -= 1
	
	PhysicsServer2D.body_set_state_sync_callback(body_rid , state_callback)

	while true:
		var body_trans = PhysicsServer2D.body_get_state(body_rid , PhysicsServer2D.BodyState.BODY_STATE_TRANSFORM)
		
		if body_trans.origin.y > 820 or health_info[0] <= 0:
			if is_rock and body_trans.origin.y > 820:
				on_trash_escaped()
			elif is_rock:
				RenderingServer.canvas_item_set_material(visual_rid , RID())
				RenderingServer.canvas_item_add_animation_slice(visual_rid , 0.5 , 0.0 , 1.0)
				for i in range(5):
					RenderingServer.canvas_item_clear(visual_rid)
					RenderingServer.canvas_item_add_texture_rect_region(visual_rid , Rect2(-64,-64,128,128) , trash_clear_texture.get_rid() ,  Rect2(128*i,0,128,128))
					await get_tree().process_frame
					await get_tree().process_frame
			else:
				Infrastructure.change_chips(Infrastructure.Categories.WATER , 1)
			active_bodies.erase(body)
			RenderingServer.free_rid(visual_rid)
			PhysicsServer2D.free_rid(body_rid)
			PhysicsServer2D.free_rid(shape_rid)
			break
		
		await get_tree().physics_frame
		await get_tree().physics_frame
func on_trash_escaped():
	spawn_frequency = start_frequency

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	item_callback = drop_init

func _physics_process(delta: float) -> void:
	objects_to_spawn += spawn_frequency * delta
	
	while objects_to_spawn > 1:
		create_item()
		spawn_frequency += frequency_increase
		objects_to_spawn -= 1

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	RenderingServer.force_sync()
	if not get_viewport().gui_disable_input:
		$Pad.global_position.x = get_viewport().get_mouse_position().x
