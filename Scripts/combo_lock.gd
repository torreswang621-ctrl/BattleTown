extends Control

signal unlocked
const WHEEL_SCENE: PackedScene = preload("res://Scenes/combo_wheel.tscn")
@export var lock_colour: String = "Blue"
@export var slot_count: int = 10
@export var combination: Array[int] = [1, 2, 3]
@export var background_path: String = ""
@export var slot_path: String = ""
@onready var background: TextureRect = $Background
@onready var wheels_container: HBoxContainer = $Wheels

var wheels: Array[TextureRect] = []
var is_unlocked: bool = false

func _ready() -> void:
	if background_path.is_empty():
		background_path = ("res://Assets/Placeholders/" + lock_colour + "_ComboLock_Placeholder.png")
	if slot_path.is_empty():
		slot_path = ("res://Assets/Placeholders/" + str(slot_count) + "_Slot_Placeholder.png")
	initialize(combination, slot_count, lock_colour)

func initialize(input_combination: Array[int], input_slot_count: int, input_colour: String) -> void:
	combination = input_combination.duplicate()
	slot_count = maxi(1, input_slot_count)
	lock_colour = input_colour
	is_unlocked = false
	if not is_node_ready():
		return
	_load_assets()
	_create_wheels()
	
func _load_assets() -> void:
	if ResourceLoader.exists(background_path):
		background.texture = load(background_path)
	else:
		push_error("bro forgot to add a background image :skull:" + background_path)
	if ResourceLoader.exists(slot_path):
		_slot_texture = load(slot_path) as Texture2D
	else:
		push_error(" bro forgot to add a wheel image" + slot_path)
var _slot_texture: Texture2D

func _create_wheels() -> void:
	for child in wheels_container.get_children():
		child.queue_free()
	wheels.clear()
	if _slot_texture == null:
		return
	for i in range(combination.size()):
		var wheel := WHEEL_SCENE.instantiate()
		wheels_container.add_child(wheel)
		wheel.initialize(_slot_texture, slot_count)
		wheel.value_changed.connect(_on_wheel_value_changed)
		wheel.value = 0
		wheel.update_display()
		wheels.append(wheel)
		
func _on_wheel_value_changed(_value: int) -> void:
	check_combination()
	
func check_combination() -> bool:
	if is_unlocked:
		return true
	if wheels.size() != combination.size():
		return false
	for i in range(wheels.size()):
		var displayed_number: int = wheels[i].value + 1
		if displayed_number != combination[i]:
			return false
	is_unlocked = true
	print("yay u got the code")
	unlocked.emit()
	return true
	
func set_combination(input_combination: Array[int]) -> void:
	combination = input_combination.duplicate()
	is_unlocked = false
	_create_wheels()
