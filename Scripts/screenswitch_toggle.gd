extends Node
class_name ScreenRoute

#torres this is the level ID
@export_range(1,999) var level_number: int = 1
@export var placeholder: CanvasItem
@export var placeholder_texture: Texture2D
@export var screen_anchor: Node2D
#set one of these to 0 to disable them
@export_range(0,999) var up_level: int = 0
@export_range(0,999) var down_level: int = 0
@export_range(0,999) var left_level: int = 0
@export_range(0,999) var right_level: int = 0
#arrow visuals if u want them
@export var up_arrow: CanvasItem
@export var down_arrow: CanvasItem
@export var left_arrow: CanvasItem
@export var right_arrow: CanvasItem

@export var up_button: BaseButton
@export var down_button: BaseButton
@export var left_button: BaseButton
@export var right_button: BaseButton
