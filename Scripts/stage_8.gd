extends HLevel

@onready var boss: AreaEnemy = $Enemies/Heart
const Ball=preload("res://Scenes/cotton_ball.tscn")

var capsule_triggers=[192,1120,0]
var capsules=[[Global.Weapons.M,Global.Weapons.B],Global.Weapons.S]
var capsule_y=[[80,160],176]
var trigger_idx:=0


func _ready() -> void:
	super()
	max_lvl_x=2656
	
