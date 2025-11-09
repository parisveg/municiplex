extends GridContainer

@export var Display : TextureRect
@export var Controller : AnimationPlayer
@export var ChipTracker : Control
@export var thumbnail_mode := false

var infracell = preload("res://scenes/interface/InfrastructureCell.tscn")
var active_vp : SubViewport = null
var last_position := Vector2()
var busy = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Infrastructure.child_entered_tree.connect(update)
	for i in range(0):
		for category in Infrastructure.InfrastructureType.values():
			Infrastructure.add_scene(category)
	await get_tree().create_timer(randi() % 10 + 3).timeout
	if thumbnail_mode:
		for vp : SubViewport in Infrastructure.get_children():
			vp.get_texture().get_image().save_png("res://interface/infrastructure/" + vp.name + ".png")
func update(new=null):
	var cell_count = Infrastructure.get_children().size()
	for i in range(4):
		if floor(sqrt(cell_count)) >= i+1:
			columns = i+1
	for c in get_children():
		c.queue_free()
	for vp : SubViewport in Infrastructure.get_children():
		var new_cell := infracell.instantiate()
		new_cell.get_node('TextureRect').texture = vp.get_texture()
		new_cell.get_node("Button").pressed.connect(display_cell.bind(vp , new_cell))
		new_cell.custom_minimum_size = get_parent().size / clamp(columns + 1 , 2 , 4)
		add_child(new_cell)

func display_cell(vp : SubViewport = null , cell=null):
	if busy:
		return
	busy = true
	if not active_vp:
		active_vp = vp
		Infrastructure.active_index = vp.index
		var tween = create_tween()
		Display.texture = vp.get_texture()
		Display.visible = true
		Display.size = get_parent().size / clamp(columns + 1 , 2 , 4)
		Display.global_position = cell.global_position
		last_position = cell.global_position
		tween.set_parallel(true)
		tween.set_trans(Tween.TRANS_CUBIC)
		tween.tween_property(Display , "size" , Vector2(1280,720) , 0.5)
		tween.tween_property(Display , "position" , Vector2() , 0.5)
		await tween.finished
		Controller.play("EnablePanels")
		ChipTracker.category = vp.category
		
	elif active_vp == vp:
		Controller.play_backwards("EnablePanels")
		active_vp = null
		Infrastructure.active_index = -2
		var tween = create_tween()
		tween.set_parallel(true)
		tween.set_trans(Tween.TRANS_CUBIC)
		tween.tween_property(Display , "size" , get_parent().size / clamp(columns + 1 , 2 , 4) , 0.5)
		tween.tween_property(Display , "global_position" , last_position , 0.5)
		await tween.finished
		Display.visible = false
	busy = false

func _input(event: InputEvent) -> void:
	if event is InputEventKey:
		if event.keycode == KEY_ESCAPE and event.is_pressed() and active_vp:
			print("escam=oug")
			display_cell(active_vp)
	if active_vp:
		active_vp.push_input(event , true)
