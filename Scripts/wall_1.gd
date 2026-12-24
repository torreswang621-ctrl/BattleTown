extends Node2D

@export var inventory: Node2D

func _enter_tree() -> void:
	$Door.inventory = inventory	

func _ready() -> void:
	$CabinetKey.initialize("Key", true)
	$CabinetEmpty.initialize("Empty", false)
	$CabinetEmpty2.initialize("Empty", true)
