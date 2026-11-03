extends AreaEnemy

@export var left_side:bool
@onready var joint:=$Boss3Joint/Boss3Joint2/Boss3Joint3/Boss3Joint4/Boss3End
@onready var bill=get_tree().current_scene.stage.get_node("Bill")
var alive:=true
var base_hp:=16
var points:=2000
# Called when the node enters the scene tree for the first time.
func initialize() -> void:
	self.visible=true
	var tween=get_tree().create_tween()
	while joint!=$Boss3Joint:
		tween.tween_property(joint,"position",11.312*Vector2(-1 if left_side else 1,-1),0.325).as_relative()
		joint=joint.get_parent()
	if alive:
		jiggle(tween)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if alive:
		$CollisionShape2D.position=$Boss3Joint/Boss3Joint2/Boss3Joint3/Boss3Joint4/Boss3End.position

func jiggle(tween):
	if alive:
		arm_rotate(tween,1)
		tween.tween_property($Boss3Joint,"rotation_degrees",(-1 if left_side else 1)*90,0.65).as_relative()
		arm_rotate(tween,-1)
		for i in 2:
			tween.tween_property($Boss3Joint,"rotation_degrees",(1 if left_side else -1)*180,0.65).as_relative()
			arm_rotate(tween,1)
			tween.tween_property($Boss3Joint,"rotation_degrees",(-1 if left_side else 1)*180,0.65).as_relative()
			arm_rotate(tween,-1)
		arm_spin(tween)

func arm_spin(tween):
	if alive:
		tween.tween_property($Boss3Joint,"rotation_degrees",540 if left_side else -540,1.125).as_relative()
		var cur=$Boss3Joint/Boss3Joint2
		while cur:
			tween.tween_property(cur,"rotation_degrees",0,0.325)
			tween.parallel()
			cur=cur.get_child(0)
		tween.tween_interval(0.5)
		arm_rotate(tween,-1)
		tween.parallel()
		tween.tween_property($Boss3Joint,"rotation_degrees",-90 if left_side else 90,0.325).as_relative()
		await tween.finished
		tween.kill()
		await get_tree().create_timer(1.0).timeout
		$Boss3Joint.rotation_degrees=abs($Boss3Joint.rotation_degrees)
		print($Boss3Joint.rotation_degrees)
		aim()	
		
func arm_rotate(tween:Tween,dir:int):
	if alive:
		tween.tween_property($Boss3Joint,"rotation_degrees",(-dir if left_side else dir)*90,0.325).as_relative()
		tween.parallel()
		tween.tween_property($Boss3Joint/Boss3Joint2 ,"rotation_degrees",(dir if left_side else -dir)*22.5,0.325)
		tween.parallel()
		tween.tween_property($Boss3Joint/Boss3Joint2/Boss3Joint3,"rotation_degrees",(dir if left_side else -dir)*45,0.325)
		tween.parallel()
		tween.tween_property($Boss3Joint/Boss3Joint2/Boss3Joint3/Boss3Joint4,"rotation_degrees",(dir if left_side else -dir)*22.5,0.325)

func aim():
	if alive:
		var dir=(bill.global_position-self.global_position).normalized()
		var angle=atan2(dir.y,dir.x) #calculating the angle b/w bill and arm
		var cur=$Boss3Joint/Boss3Joint2
		var tween=get_tree().create_tween()
		tween.tween_property($Boss3Joint,"rotation",angle+(3 if left_side else 1)*PI/4,1.0)
		while cur:
			tween.parallel()
			tween.tween_property(cur,"rotation_degrees",0,1.0)
			cur=cur.get_child(0)
		await get_tree().create_timer(0.5).timeout
		await tween.finished
		tween.kill()
		var projectile=load("res://Scenes/boss_3_projectile.tscn").instantiate()
		projectile.dir=dir
		self.get_parent().add_child(projectile)
		projectile.global_position=$Boss3Joint/Boss3Joint2/Boss3Joint3/Boss3Joint4/Boss3End.global_position
		tween=get_tree().create_tween()
		tween.tween_property($Boss3Joint,"rotation_degrees",90*(-1 if left_side else 1),1.125)
		arm_rotate(tween,-1)
		jiggle(tween)
	
func death():
	alive=false
	self.set_collision_layer_value(6,false)
	joint=$Boss3Joint/Boss3Joint2/Boss3Joint3/Boss3Joint4/Boss3End
	while joint!=$Boss3Joint:
		joint.play("blast")
		joint=joint.get_parent()
	joint.play("blast")
	await joint.animation_finished
	self.queue_free()
	
