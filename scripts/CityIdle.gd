extends Control

@export var tint_weight : float
@export var active_world : SubViewport
@export var scene_color = Color()
@export var BuildingDisplay : Control

@export var current_city : City
@export var current_building : Building
@export var current_room : int

@export var MapMarker : Control

var active_building = null
var display_status = DISPLAY_TYPE.CITY 

enum DISPLAY_TYPE {CITY , BUILDING , ROOM}

func on_sky_light_changed(new):
	scene_color = Color(1.1,1,1).lerp(new , tint_weight)
	for n in get_tree().get_nodes_in_group("SceneTinted"):
		if is_ancestor_of(n):
			n.self_modulate = scene_color

func update_building_display(building : Building):
	if active_building == building:
		active_building = null
		MapMarker.visible = false
	else:
		active_building = building
	BuildingDisplay.set_building(active_building)
	
	for option in $Interface/MainPanel/RightPanel/BuildingOptions.get_children():
		option.disabled = (active_building == null)
	change_display(DISPLAY_TYPE.BUILDING if not active_building else DISPLAY_TYPE.CITY)

func _unhandled_input(event: InputEvent) -> void:
	active_world.push_input(event)


func set_display_building(building : Building):
	pass

func change_display(new : DISPLAY_TYPE):
	var target
	for c in $MainDisplay.get_children():
		c.visible = false
	match new:
		DISPLAY_TYPE.CITY:
			target = $MainDisplay/BuildingDisplay
		DISPLAY_TYPE.BUILDING:
			target = $MainDisplay/CityDisplay
		DISPLAY_TYPE.ROOM:
			pass;
	
	target.visible = true
	$MainDisplay/DisplayFocusButton.visible = true

func toggle_display():
	if display_status == DISPLAY_TYPE.CITY:
		display_status = DISPLAY_TYPE.BUILDING
	else:
		display_status = DISPLAY_TYPE.CITY
	change_display(display_status)

func _ready() -> void:
	WorldInfo.sky_light_changed.connect(on_sky_light_changed)
	
	while true:
		for type in Building.TYPE:
			var BuyBuildings = $Interface/MainPanel/BottomPanel/BuildingButtons/BuyBuildings
			if BuyBuildings.building:
				BuyBuildings.building.type = Building.TYPE[type]
				BuyBuildings.set_building(BuyBuildings.building)
				
			await get_tree().create_timer(1).timeout

func _process(delta: float) -> void:
	Settings.zoom = $WorldInterface/LeftPanel/Zoom/VScrollBar.value
