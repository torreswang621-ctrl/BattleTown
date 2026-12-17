extends Node2D

func _process(delta: float) -> void:
	$Chungie.play("default")
	$Hez.play("default")
	$Torres.play("default")


func _back() -> void:
	get_tree().change_scene_to_file("res://Scenes/menu.tscn")
