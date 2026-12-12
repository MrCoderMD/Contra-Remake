extends Pseudo3d
var is_base1:=false
var cores:=[1,4,2,2,2,1,1,1]
const boss_area=preload("res://Scenes/stage_4_boss.tscn")
const Levels:=8
const wall_coords=[[Vector2(136,104),Vector2(160,104),Vector2(184,104)], #1
	[Vector2(136,112),Vector2(152,112),Vector2(168,112),Vector2(184,112)], #2
	[Vector2(152,104),Vector2(168,104),Vector2(160,88)], #3
	[Vector2(160,96),Vector2(152,112),Vector2(168,112)], #4
	[Vector2(136,104),Vector2(160,104),Vector2(184,104)], #5
	[Vector2(160,104)], #6
	[Vector2(160,104),Vector2(160,88)], #7
	[Vector2(160,104),Vector2(136,104),Vector2(184,104),Vector2(160,80)]] #8
const objs=[[1,3,1],[0,0,0,0],[3,3,1],[1,0,0],[0,1,0],[0],[1,0],[2,1,1,1]]
const red_spawn=[Global.Weapons.D,Global.Weapons.F,Global.Weapons.L,Global.Weapons.B,\
	Global.Weapons.R,Global.Weapons.S,Global.Weapons.F,Global.Weapons.M]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	super()
	$Wall/BaseMineSlot.visible=(level==6)
	if level==6:
		$MineTimer.start(3.0)
	$BombTimer.start(1.0)
	await get_tree().process_frame
	for core in $Enemies.get_children():
		if core.has_node("AnimatedSprite2D"):
			core.anim.play("default")
