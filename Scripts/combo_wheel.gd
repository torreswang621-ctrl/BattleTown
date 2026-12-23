extends TextureRect

signal value_changed(value: int)

var slot_count: int = 10
var value: int = 0
var slot_texture: Texture2D

func initialize(input_texture: Texture2D, input_slot_count: int) -> void:
	slot_texture = input_texture
	slot_count = maxi(1, input_slot_count)
	value = 0
	expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	custom_minimum_size = Vector2(95, 95)
	update_display()
	
func advance() -> void:
	if slot_count <= 0:
		return
	value = (value + 1) % slot_count
	update_display()
	value_changed.emit(value)
	
func update_display() -> void:
	if slot_texture == null:
		return
	var image_height: int = slot_texture.get_height()
	var top:int = roundi(float(value*image_height) / float(slot_count))
	var bottom: int = roundi(float((value + 1) * image_height) / float(slot_count))
	var tile_height: int = bottom - top
	var atlas := AtlasTexture.new()
	atlas.atlas = slot_texture
	atlas.region = Rect2(0, top, slot_texture.get_width(), tile_height)
	texture = atlas
	
func _gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			advance()
			accept_event()
