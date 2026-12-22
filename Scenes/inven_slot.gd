extends Node2D
var num
func init(input:int):
	num = input

func change(input:String, selected:int):
	if input == "":
		$Item.visible = false
		return
	else:
		$Item.visible = true
		$Item.texture = load("res://Assets/Items/" + input +".png")
	if selected == num:
		$Slot.texture = load("res://Assets/InvenSlotSelected.png")
	else:
		$Slot.texture = load("res://Assets/InvenSlot.png")


func _on_area_2d_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	print(num)
	if event.is_action_pressed("click"):
		get_parent().select(num)
