extends Node

var config=ConfigFile.new()
const SETTINGS_FILE_PATH = "user://contra_settings.ini"

func _ready() -> void:
	if !FileAccess.file_exists(SETTINGS_FILE_PATH):
		config.set_value("game","music_volume",100)
		config.set_value("game","sfx_volume",100)
		config.set_value("game","sensi",50)
		config.set_value("game","fps",true)
		
		config.set_value("controls","jump",[Vector2(393,133),1.0,1.0])
		config.set_value("controls","shoot",[Vector2(375,196),1.0,1.0])
		config.set_value("controls","pause",[Vector2(413,14),1.0,1.0])
		config.set_value("controls","joystick",[Vector2(61,174),1.0,1.0])
		
		config.set_value("play","hiscore",20000)
		config.set_value("play","level",1)
		
		config.save(SETTINGS_FILE_PATH)
		
	else:
		config.load(SETTINGS_FILE_PATH)
		
func save_game_setting(key:String,value:int):
	config.set_value("game",key,value)
	config.save(SETTINGS_FILE_PATH)
	
func load_game_settings():
	var game_settings={}
	for key in config.get_section_keys("game"):
		game_settings[key]=config.get_value("game",key)
	return game_settings
	
func save_control_settings(key:String,value:Array):
	config.set_value("controls",key,value)
	config.save(SETTINGS_FILE_PATH)

func load_control_settings():
	var control_settings={}
	for key in config.get_section_keys("controls"):
		control_settings[key]=config.get_value("controls",key)
	return control_settings
	
func save_play_settings(key:String,value:int):
	config.set_value("play",key,value)
	config.save(SETTINGS_FILE_PATH)

func load_play_settings():
	var play_settings={}
	for key in config.get_section_keys("play"):
		play_settings[key]=config.get_value("play",key)
	return play_settings
