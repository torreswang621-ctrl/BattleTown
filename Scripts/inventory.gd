extends Node2D


func _ready() -> void:
	pass
func update_inventory():
	$InvenSlot1.change(Global.Inventory[0])
	$InvenSlot2.change(Global.Inventory[1])
	$InvenSlot3.change(Global.Inventory[2])
	$InvenSlot4.change(Global.Inventory[3])
	$InvenSlot5.change(Global.Inventory[4])
	$InvenSlot6.change(Global.Inventory[5])


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
