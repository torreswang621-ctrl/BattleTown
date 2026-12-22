extends Node2D

func _ready() -> void:
	$CabinetKey.initialize("Key", true)
	$CabinetEmpty.initialize("Empty", false)
	$CabinetEmpty2.initialize("Empty", true)
