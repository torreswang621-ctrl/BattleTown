extends Node2D
@onready var doorTexture = $Door
@onready var itemTexture = $Item
var open = false
var item = true
var itemName:String
func _ready() -> void:
	if name == "Empty":
		item = false
	else:
		itemName = name
	pass

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("click"):
		if open == false:
			open = true
		else:
			if item == true:
				if get_parent().get_parent().add_item(itemName):
					item = false #Inven full
				else:
					pass
			else:
				open = false
	update_door()
func update_door():
	if open:
		$Door.texture = load("res://Assets/CabinetOpen.png")
	else:
		$Door.texture = load("res://Assets/CabinetClosed.png")
	if item:
		$Item.visible = true
		$Item.texture = load("res://Assets/Items/" + itemName + ".png")
	else:
		$Item.visible = false
