extends Pseudo3d

var is_base1:=true
var cores:=1

const boss_area=preload("res://Scenes/stage_2_boss.tscn")
const Levels:=5
const wall_coords=[[Vector2(160,104)],
	[Vector2(136,104),Vector2(184,104)],
	[Vector2(136,104),Vector2(184,104),Vector2(160,112)],
	[Vector2(160,104),Vector2(160,88)],
	[Vector2(160,104),Vector2(136,104),Vector2(184,104),Vector2(160,80)]]
const objs=[[0],[0,1],[1,1,0],[0,1],[2,1,1,1]]
const mine_x:=8

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	super()
	$Wall/BaseMineSlot.visible=(level==4)
	if level==4:
		$MineTimer.start(1.0)
	await get_tree().process_frame
	for core in $Enemies.get_children():
		if core.has_node("AnimatedSprite2D"):
			core.anim.play("default")

func _on_bullet_kill_zone_area_entered(area: Area2D) -> void:
	area.queue_free()


func _on_enemy_bullet_kill_zone_area_entered(area: Area2D) -> void:
	if area is EnemyBullet:
		area.queue_free()
		
