extends Node

enum Weapons{D,F,M,L,S,R,B,BOMB} #Declaring weopons (Default,Machine,Spread,Laser,Flamer)

var default_config={
	"jump":[Vector2(393,133),0.05],
	"shoot":[Vector2(375,196),0.15],
	"pause":[Vector2(413,14),0.05],
	"joystick":[Vector2(61,174),0.333]
}

var level_name=["JUNGLE","BASE 1","WATERFALL","BASE 2","SNOW FIELD","ENERGY ZONE","HANGAR","ALIEN'S LAIR"]

var score:=0
var lives:=3
var weapon:=Weapons.D #Decides current weopon
var difficulty:=1.0
var FireInterval=[0.2,0.2,0.15,0.5,0.2]
var level:int
var hiscore:int
const GRAVITY:=384.0

var cheats={
	"s":["ui_left","ui_down","ui_right","ui_down","ui_left","ui_accept","ui_shoot"],
	"l":["ui_down","ui_right","ui_accept","ui_shoot"],
	"m":["ui_up","ui_down","ui_up","ui_down","ui_accept","ui_shoot"],
	"f":["ui_left","ui_down","ui_up","ui_right","ui_accept","ui_shoot"],
	"30":["ui_up","ui_up","ui_down","ui_down","ui_left","ui_left","ui_right","ui_right","ui_accept","ui_shoot"],
	"god":["ui_left","ui_down","ui_right","ui_up","ui_left","ui_accept","ui_shoot"]
}

var cheats_index={ #A dict consists of an index checking correctness of a cheat. If the combo is incorrect, the 
	"s":0, #2nd element will become false, preventing further combo checks
	"l":0,
	"m":0,
	"f":0,
	"30":0,
	"god":0}

func _ready() -> void:
	var play=Config.load_play_settings()
	level=0
	hiscore=play["hiscore"]

func bool_to_dir(condition:bool):
	return 1 if condition else -1
