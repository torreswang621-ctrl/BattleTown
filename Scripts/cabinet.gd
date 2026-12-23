extends Node2D
@onready var doorTexture = $Door
@onready var itemTexture = $Item
var open = false
var item = true
var legs = false
var itemName:String
func initialize(input:String, leg:bool) -> void:
	if input == "Empty":
		item = false
	else:
		itemName = input
	legs = leg
	if legs:
		$Back.texture = load("res://Assets/CabinetBackLegs.png")
		$Area2D/CollisionShape2D.position = Vector2(128, 102)
	else:
		$Back.texture = load("res://Assets/CabinetBack.png")
		$Area2D/CollisionShape2D.position = Vector2(128, 120)
	update_door()


func update_door():
	if open:
		if legs:
			$Door.texture = load("res://Assets/CabinetOpenLegs.png")
		else:
			$Door.texture = load("res://Assets/CabinetOpen.png")
	else:
		if legs:
			$Door.texture = load("res://Assets/CabinetClosedLegs.png")
		else:
			$Door.texture = load("res://Assets/CabinetClosed.png")
	if item:
		$Item.visible = true
		$Item.texture = load("res://Assets/Items/" + itemName + ".png")
	else:
		$Item.visible = false


func _on_area_2d_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if event.is_action_pressed("click"):
		if open == false:
			open = true
		else:
			if item == true:
				if get_tree().root.get_node("Level1").add_item(itemName):
					item = false #Inven full
				else:
					pass
			else:
				open = false
	update_door()
