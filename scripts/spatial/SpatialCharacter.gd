extends CharacterBody3D


const SPEED = 5.0
const JUMP_VELOCITY = 4.5


func _physics_process(delta: float) -> void:
	var camera = get_viewport().get_camera_3d()
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var input_dir := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	var direction = (((camera.global_basis.z * input_dir.y) + (camera.global_basis.x * input_dir.x)) * Vector3(1,0,1)).normalized()
	if direction:
		var normal =  get_floor_normal() if get_floor_normal() else Vector3.UP
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
		$CollisionShape3D.look_at($CollisionShape3D.global_position + (direction * Vector3(1,0,1) ).normalized() , Vector3.UP)
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)
	
	move_and_slide()
