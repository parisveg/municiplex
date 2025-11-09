extends Control

@export var Controller : AnimationPlayer

var shop_toggled = false

func toggle_shop():
	shop_toggled = not shop_toggled
	if shop_toggled:
		Controller.play("EnableShop")
	else:
		Controller.play_backwards("EnableShop")
