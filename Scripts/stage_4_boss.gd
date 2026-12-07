extends Pseudo3DBoss

const Bullet5=preload("res://Scenes/bullet_5.tscn")
const Enemies=[preload("res://Scenes/rangel.tscn"),preload("res://Scenes/garth.tscn")]

var bosses:=2
var cores:=3

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	super()
	$Enemies/Godomuga.connect("Death",check_boss)
	$Enemies/Godomuga2.connect("Death",check_boss)
	$Enemies/BossCore.connect("core_destroyed",check_cores)
	$Enemies/BossCore2.connect("core_destroyed",check_cores)
	$Enemies/BossCore3.connect("core_destroyed",check_cores)

func check_boss():
	bosses-=1
	if bosses==0:
		finish_stage()
		
func check_cores():
	self.cores-=1
	if self.cores<=0:
		$Enemies/Godomuga.activate()
		$Enemies/Godomuga2.activate()
		$Enemies/Godomuga/ShootTimer.start(2.0)
		$Enemies/Godomuga2/ShootTimer.start(2.0)
		await get_tree().create_timer(0.5).timeout
		$Enemies/Godomuga/AnimationPlayer.play("merge")
		$Enemies/Godomuga2/AnimationPlayer.play("merge")


func _on_spawn_timer_timeout() -> void:
	var id=randi()%2
	for y in [164,104]:
		for x in [65,255]:
			var enemy=Enemies[id].instantiate()
			enemy.global_position=Vector2(x,y)
			enemy.direction=sign(160-x)
			$Enemies.add_child(enemy)
		await get_tree().create_timer(0.5).timeout
	if !$Enemies/Godomuga.visible:
		$SpawnTimer.start(3.0)	
