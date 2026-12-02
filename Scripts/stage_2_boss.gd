extends Pseudo3DBoss

var cores:=4
@onready var boss=$Enemies/Garmakilma

func _ready() -> void:
	$Enemies/BossCore.connect("core_destroyed",check_cores)
	$Enemies/BossCore2.connect("core_destroyed",check_cores)
	$Enemies/BossCore3.connect("core_destroyed",check_cores)
	$Enemies/BossCore4.connect("core_destroyed",check_cores)
	self.boss.connect("stage_clear",finish_stage)
	super()
	
	
func check_cores():
	self.cores-=1
	if self.cores<=0:
		self.boss.visible=true
		self.boss.can_move=true
		self.boss.set_collision_layer_value(6,true)
		self.boss.get_node("ShootTimer").start(1.0)

	stage_clear()
