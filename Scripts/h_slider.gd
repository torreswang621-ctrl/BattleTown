extends HSlider


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var empty := ImageTexture.new()
	for icon_name in ["grabber", "grabber_highlight", "grabber_disabled"]:
		add_theme_icon_override(icon_name, empty)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
