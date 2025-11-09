extends Node



enum Categories {WATER, ELECTRICITY , TRANSPORT, HEALTH, JUSTICE}
enum InfrastructureType {WATER_FILTERING , ELECTRICITY_LIGHTNING , TRANSPORT_TRAFFIC_JAM , HEALTH_PEST_CONTROL , JUSTICE_JUDGEMENT}

const InfrastructureIcons = {
	Categories.WATER : preload("res://textures/Drop.png"),
	Categories.ELECTRICITY : preload("res://icon.svg"),
	Categories.TRANSPORT : preload("res://icon.svg"),
	Categories.HEALTH : preload("res://interface/icons/MedicineHeart.png"),
	Categories.JUSTICE : preload("res://icon.svg")
}

const InfrastructureThumbnails =  {
	InfrastructureType.WATER_FILTERING : preload("res://interface/infrastructure/WaterFiltering.png"),
	InfrastructureType.ELECTRICITY_LIGHTNING : preload("res://interface/infrastructure/ElectricityLightning.png"),
	InfrastructureType.TRANSPORT_TRAFFIC_JAM : preload("res://interface/infrastructure/TransportTrafficJam.png"),
	InfrastructureType.HEALTH_PEST_CONTROL : preload("res://interface/infrastructure/HealthPestControl.png"),
	InfrastructureType.JUSTICE_JUDGEMENT : preload("res://interface/infrastructure/JusticeJudgement.png")
}

const  InfrastructureColors = {
	Categories.WATER : Color("00a1ff"),
	Categories.ELECTRICITY : Color("ffaa00"),
	Categories.TRANSPORT : Color("b04900"),
	Categories.HEALTH : Color("00b078"),
	Categories.JUSTICE : Color("2c00b0"),
}

const InfrastructureScenes = {
	InfrastructureType.WATER_FILTERING : preload("res://scenes/infrastructure/WaterFiltering.tscn"),
	InfrastructureType.ELECTRICITY_LIGHTNING : preload("res://scenes/infrastructure/ElectricityLightning.tscn"),
	InfrastructureType.TRANSPORT_TRAFFIC_JAM : preload("res://scenes/infrastructure/TransportTrafficJam.tscn"),
	InfrastructureType.HEALTH_PEST_CONTROL : preload("res://scenes/infrastructure/HealthPestControl.tscn"),
	InfrastructureType.JUSTICE_JUDGEMENT : preload("res://scenes/infrastructure/JusticeJudgement.tscn")
}

var i = 0

@export var active_index = -2
@export var money = 9000 : set = set_money
@export var chips : Dictionary[Categories , float] = {
	Categories.WATER : 0,
	Categories.ELECTRICITY : 0,
	Categories.TRANSPORT : 0,
	Categories.HEALTH : 0,
	Categories.JUSTICE : 0,
}

signal chips_changed
signal money_changed

func set_money(new):
	money = new
	money_changed.emit(new)

func set_chips(category : Categories , amount : float):
	chips[category] = amount
	chips_changed.emit(category , amount)

func get_chips(category : Categories):
	return chips[category]

func get_infrastructure_cost():
	return 1000

func change_chips(category : Categories , amount : float):
	set_chips(category ,  get_chips(category) + amount)

func add_scene(enum_scene : InfrastructureType):
	var scene = InfrastructureScenes[enum_scene].instantiate()
	add_child(scene)
	scene.index = i
	i += 1
	return scene

func buy_infrastructure(type : InfrastructureType):
	var cost = get_infrastructure_cost()
	if money >= cost:
		add_scene(type)
		self.money -= cost
