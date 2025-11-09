extends CanvasLayer

@export var MenuController : AnimationPlayer

func open_idle():
	MenuController.play("menu")

func open_settings():
	MenuController.play("settings")

func close_settings():
	MenuController.play_backwards("settings")
