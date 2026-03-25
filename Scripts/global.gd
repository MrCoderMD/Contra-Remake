extends Node

enum Weapons{D,M,S,L,F,R} #Declaring weopons (Default,Machine,Spread,Laser,Flamer)

var default_config={
	"jump":[Vector2(589,197),0.1],
	"shoot":[Vector2(537,295),0.25],
	"pause":[Vector2(617,22),0.1],
	"joystick":[Vector2(91,272),0.5]
}

var level_name=["JUNGLE","BASE 1","WATERFALL","BASE 2","SNOW FIELD","ENERGY ZONE","HANGAR","ALIEN'S LAIR"]

var score:=0
var lives:=3
var weapon:=Weapons.D #Decides current weopon
var difficulty:=1.0
var FireInterval=[0.2,0.15,0.3,0.5,0.3]
var level:int
var hiscore:int
const GRAVITY:=384.0

func _ready() -> void:
	var play=Config.load_play_settings()
	level=play["level"]
	hiscore=play["hiscore"]
