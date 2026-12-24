extends Node2D

@export var inventory: Node2D
@export var weneedkeys: String = "Key"
@onready var closed_door: Sprite2D = $ClosedDoor
@onready var open_door: Sprite2D = $OpenDoor
@onready var area: Area2D = $Area2D
@onready var collision: CollisionShape2D = $Area2D/CollisionShape2D
@onready var locked_panel: Control = $LockedLayer/LockedPanel
@onready var locked_texture: TextureRect = $LockedLayer/LockedPanel/LockedTexture
@onready var locked_label: Label = $LockedLayer/LockedPanel/LockedLabel
var is_open := false
var locked_fade: Tween

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	closed_door.show()
	open_door.hide()
	locked_panel.hide()
	area.input_event.connect(_on_area_input_event)
	
func _on_area_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			try_to_open_the_door()
			
func try_to_open_the_door() -> void:
	if is_open:
		return
	var slot_index: int = inventory.selected -1
	if slot_index < 0 or slot_index >= Global.Inventory.size():
		show_locked_message()
		return
	if Global.Inventory[slot_index] != weneedkeys:
		show_locked_message()
		return
	Global.Inventory[slot_index] = ""
	inventory.selected = 0
	inventory.update_inventory()
	is_open =true
	closed_door.hide()
	open_door.show()
	collision.set_deferred("disabled", true)
	area.set_deferred("input_pickable", false)
	
func show_locked_message() -> void:
	if locked_fade and locked_fade.is_running():
		locked_fade.kill()
	locked_panel.modulate = Color(1, 1, 1, 1)
	locked_panel.show()
	locked_fade = create_tween()
	locked_fade.tween_interval(0.5)
	locked_fade.tween_property(locked_panel, "modulate", Color(1, 1, 1, 0), 0.35)
	locked_fade.tween_callback(locked_panel.hide)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
