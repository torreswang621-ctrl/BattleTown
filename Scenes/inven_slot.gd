extends Node2D

func change(input:String):
	if input == "":
		$Item.visible = false
		return
	else:
		$Item.visible = true
		$Item.texture = load("res://Assets/Items/" + input +".png")
