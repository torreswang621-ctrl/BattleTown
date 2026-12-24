extends Node2D

@onready var combo_lock: Control = $ComboLock

func _enter_tree() -> void:
	$ScreenSwitcher.inventory = $Inventory

func _ready() -> void:
	$Inventory.update_inventory()
	var code: Array[int] = [2, 3, 4]
	combo_lock.initialize(code, 10, "Blue")

func add_item(input:String) -> bool:
	var index = 0
	while index < Global.Inventory.size():
		if Global.Inventory[index] == "":
			Global.Inventory[index] = input
			$Inventory.update_inventory()
			return true
		else:
			index += 1
	return false


func _on_combo_lock_unlocked() -> void:
	print("torres gonna add smthn that happens when this is unlocked")
	#configure the code and assets it uses in the control node's inspector
