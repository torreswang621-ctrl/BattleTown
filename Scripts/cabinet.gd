extends Node2D
@onready var doorTexture = $Door
@onready var itemTexture = $Item
var open = false
var item = true
func _ready() -> void:
	pass

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("click"):
		if open == false:
			open = true
		else:
			if item == true:
				item = false
			else:
				open = false
func _process(delta: float) -> void:
	pass
