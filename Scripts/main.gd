extends Node2D

func _ready() -> void:
	$Inventory.update_inventory()

func add_item(input:String) -> bool:
	var index = 0
	while index < Global.Inventory.size()-1:
		if Global.Inventory[index] == "":
			Global.Inventory[index] = input
			$Inventory.update_inventory()
			return true
		else:
			index += 1
	return false
