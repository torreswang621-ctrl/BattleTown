extends Node2D
var selected = 0

func _ready() -> void:
	$InvenSlot1.init(1)
	$InvenSlot2.init(2)
	$InvenSlot3.init(3)
	$InvenSlot4.init(4)
	$InvenSlot5.init(5)
	$InvenSlot6.init(6)
func update_inventory():
	$InvenSlot1.change(Global.Inventory[0], selected)
	$InvenSlot2.change(Global.Inventory[1], selected)
	$InvenSlot3.change(Global.Inventory[2], selected)
	$InvenSlot4.change(Global.Inventory[3], selected)
	$InvenSlot5.change(Global.Inventory[4], selected)
	$InvenSlot6.change(Global.Inventory[5], selected)


func select(input:int):
	if input == selected:
		selected = 0
	else:
		selected = input
	update_inventory()
