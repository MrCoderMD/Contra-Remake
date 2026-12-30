extends CanvasLayer

@onready var mslider=$MarginContainer/VBoxContainer/SoundOptions/Music/Slider
@onready var sslider=$MarginContainer/VBoxContainer/SoundOptions/Sfx/Slider
@onready var seslider=$MarginContainer/VBoxContainer/GameplayOptions/Sensi/Slider
@onready var fps_toggle = $MarginContainer/VBoxContainer/GameplayOptions/FPS/CheckButton


var is_child:=false

func _ready() -> void:
	var settings=Config.load_game_settings()
	mslider.value=settings["music_volume"]
	sslider.value=settings["sfx_volume"]
	seslider.value=settings["sensi"]
	fps_toggle.button_pressed=settings["fps"]

func _on_cancel_pressed() -> void:
	if is_child:
		self.queue_free()
	else:
		get_tree().change_scene_to_file("res://Scenes/title_screen.tscn")


func _on_save_pressed() -> void:
	Config.save_game_setting("music_volume",int(mslider.value))
	Config.save_game_setting("sfx_volume",int(sslider.value))
	Config.save_game_setting("sensi",int(seslider.value))
	Config.save_game_setting("fps",fps_toggle.button_pressed)
	if is_child:
		self.queue_free()
	else:
		get_tree().change_scene_to_file("res://Scenes/title_screen.tscn")

func _on_default_pressed() -> void:
	mslider.value=100.0
	sslider.value=100.0
	seslider.value=100.0
	fps_toggle.button_pressed=true

func _on_customize_pressed() -> void:
	if is_child:
		var layout=load("res://Scenes/layout.tscn").instantiate()
		layout.is_child=true
		add_sibling(layout)
	else:
		get_tree().change_scene_to_file("res://Scenes/layout.tscn")

func _on_check_button_toggled(toggled_on: bool) -> void:
	$MarginContainer/VBoxContainer/GameplayOptions/FPS/Value.text="ON" if toggled_on else "OFF"
