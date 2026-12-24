extends Node2D
class_name ScreenSwitcher

@export var inventory: Node2D
signal screen_changed(previous_level: int, new_level: int, direction: StringName, duration: float)
@export_group("Layout")
@export var content_root: Node2D
@export var routes: Array[ScreenRoute] = []
@export_range(1,999) var starting_level: int = 1
@export_group("Animation")
@export_range(0.0, 3.0, 0.05) var slide_duration: float = 0.4
@export var slide_transition: Tween.TransitionType = Tween.TRANS_CUBIC
@export var slide_ease: Tween.EaseType = Tween.EASE_IN_OUT
@export_group("Layering")
#negative = behind everything
@export var background_z_level: int = -100
var current_level: int
var _is_sliding := false
var _tween: Tween

func _enter_tree() -> void:
	$ContentRoot/Screen1/Wall1.inventory = inventory
	
func _ready() -> void:
	z_index = background_z_level
	current_level = starting_level
	_connect_buttons()
	_refresh_routes()
	_snap_to_current_screen()

func _connect_buttons() -> void:
	for route in routes:
		if route == null:
			continue
		_connect_button(route.up_button, route.level_number, route.up_level, &"up")
		_connect_button(route.down_button, route.level_number, route.down_level, &"down")
		_connect_button(route.left_button, route.level_number, route.left_level, &"left")
		_connect_button(route.right_button, route.level_number, route.right_level, &"right")

func _connect_button(button: BaseButton, source_level: int, target_level: int, direction: StringName) -> void:
		if button == null:
			return
		#buttons are only active when their screen is current and their destination is enabled
		button.pressed.connect(
			func() -> void:
				if current_level == source_level and target_level > 0:
					go_to_level(target_level, direction)
		)
		
func _refresh_routes() -> void:
	for route in routes:
		if route == null:
			continue
		if route.wall != null:
			route.wall.visible = true
		_set_arrow(route.up_arrow, route.up_level > 0)
		_set_arrow(route.down_arrow, route.down_level > 0)
		_set_arrow(route.left_arrow, route.left_level > 0)
		_set_arrow(route.right_arrow, route.right_level > 0)
		_set_button(route.up_button, route.up_level > 0)
		_set_button(route.down_button, route.down_level > 0)
		_set_button(route.left_button, route.left_level > 0)
		_set_button(route.right_button, route.right_level > 0)

func _set_arrow(arrow: CanvasItem, is_available: bool) -> void:
	if arrow != null:
		arrow.visible = is_available
		
func _set_button(button: BaseButton, is_available: bool) -> void:
	if button != null:
		button.visible = is_available
		button.disabled = not is_available

func go_to_level(target_level: int, direction: StringName = &"custom") -> void:
	if _is_sliding or target_level == current_level:
		return
	var target_route := _get_route(target_level)
	if target_route == null:
		push_warning("bro forgot to give a route for level %d. (ScreenSwitcher)" % target_level)
		return
	if target_route.screen_anchor == null:
		push_warning("level %d has no screen_anchor, bruh (ScreenSwitcher)" % target_level)
		return
	var previous_level := current_level
	current_level = target_level
	_is_sliding = true
	var destination := _position_to_top_left(target_route.screen_anchor)
	#print("CURRENT POSITION: ", content_root.position)
	#print("TARGET POSITION: ", destination)
	#print("ANCHOR POSITION: ", target_route.screen_anchor.position)
	if _tween != null and _tween.is_running():
		_tween.kill()
	_tween = create_tween()
	_tween.set_trans(slide_transition)
	_tween.set_ease(slide_ease)
	_tween.tween_property(content_root, "position", destination, slide_duration)
	_tween.finished.connect(_on_slide_finished)
	screen_changed.emit(previous_level, target_level, direction, slide_duration)
	
func _on_slide_finished() -> void:
	_is_sliding = false

func _snap_to_current_screen() -> void:
	if content_root == null:
		push_warning("bro assign the content_root in teh Inspector thingie (ScreenSwitcher)")
		return
	var route := _get_route(current_level)
	if route == null:
		push_warning("no route for starting level %d" % current_level)
		return
	if route.screen_anchor != null:
		content_root.position = _position_to_top_left(route.screen_anchor)

func _position_to_top_left(anchor: Node2D) -> Vector2:
	#var viewport_center := get_viewport_rect().size * 0.5
	#return viewport_center - anchor.position
	return -anchor.position
	
func _get_route(level_number: int) -> ScreenRoute:
	for route in routes:
		if route != null and route.level_number == level_number:
			return route
	return null
