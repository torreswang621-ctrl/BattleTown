extends Node2D
@onready var check_button: CheckButton = $Node/CheckButton
@onready var volume_slider: HSlider = $Node/HSlider
const Settings := "user://settings.cfg"

var fullscreen := false
var audio := 1.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	load_settings()
	apply_fullscreen()
	apply_audio()
	check_button.set_pressed_no_signal(fullscreen)
	volume_slider.set_value_no_signal(audio)

func load_settings() -> void:
	var config := ConfigFile.new()
	if config.load(Settings) == OK:
		fullscreen = config.get_value("display", "fullscreen", false)
		audio = config.get_value("audio", "master_volume", 1.0)

func save_settings() -> void:
	var config := ConfigFile.new()
	config.set_value("display", "fullscreen", fullscreen)
	config.set_value("audio", "master_volume", audio)
	config.save(Settings)

func apply_fullscreen() -> void:
	var mode := DisplayServer.WINDOW_MODE_FULLSCREEN if fullscreen \
	 else DisplayServer.WINDOW_MODE_WINDOWED
	DisplayServer.window_set_mode(mode)

func apply_audio() -> void:
	var bus_index := AudioServer.get_bus_index("Master")
	if bus_index >= 0:
		var db := linear_to_db(maxf(audio, 0.0001))
		AudioServer.set_bus_volume_db(bus_index, db)
		AudioServer.set_bus_mute(bus_index, audio <= 0.0)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

func _start() -> void:
	get_tree().change_scene_to_file("res://Scenes/main.tscn")


func _credits() -> void:
	get_tree().change_scene_to_file("res://Scenes/credits.tscn")


func _on_quit_button_pressed() -> void:
	get_tree().quit()


func _on_tutorial_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/tutorial.tscn")

func _on_check_button_toggled(toggled_on: bool) -> void:
	fullscreen = toggled_on
	apply_fullscreen()
	save_settings()

func _on_h_slider_value_changed(value: float) -> void:
	audio = value
	apply_audio()
	save_settings()
