extends AreaEnemy

@export var left_side:bool
@onready var joint:=$Boss3Joint/Boss3Joint2/Boss3Joint3/Boss3Joint4/Boss3End
var base_hp:=16
var points:=2000

func initialize() -> void:
	self.visible=true
	var tween=get_tree().create_tween()
	while joint!=$Boss3Joint:
		tween.tween_property(joint,"position:x",16,0.325)
		joint=joint.get_parent()
	if self.hp>0:
		jiggle(tween)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if self.hp>0:
		$CollisionShape2D.global_position=$Boss3Joint/Boss3Joint2/Boss3Joint3/Boss3Joint4/Boss3End.global_position

func jiggle(tween):
	if self.hp>0:
		arm_rotate(tween,1)
		tween.tween_property($Boss3Joint,"rotation_degrees",(-1 if left_side else 1)*90,0.65).as_relative()
		arm_rotate(tween,-1)
		for i in 2:
			tween.tween_property($Boss3Joint,"rotation_degrees",(1 if left_side else -1)*180,0.65).as_relative()
			arm_rotate(tween,1)
			tween.tween_property($Boss3Joint,"rotation_degrees",(-1 if left_side else 1)*180,0.65).as_relative()
			arm_rotate(tween,-1)
		await tween.finished
		tween.kill()
		shoot_projectile()
		arm_spin()

func arm_spin():
	var tween=get_tree().create_tween()
	if self.hp>0:
		tween.tween_property($Boss3Joint,"rotation_degrees",540 if left_side else -540,1.125).as_relative()
		var cur=$Boss3Joint/Boss3Joint2
		for i in 3:
			tween.tween_property(cur,"rotation_degrees",0,0.325)
			tween.parallel()
			cur=cur.get_child(0)
		tween.tween_interval(0.5)
		arm_rotate(tween,-1)
		tween.parallel()
		tween.tween_property($Boss3Joint,"rotation_degrees",-90 if left_side else 90,0.325).as_relative()
		await tween.finished
		tween.kill()
		shoot_projectile()
		await get_tree().create_timer(1.0).timeout
		aim()
		
func arm_rotate(tween:Tween,dir:int):
	if self.hp>0:
		tween.tween_property($Boss3Joint,"rotation_degrees",(-dir if left_side else dir)*90,0.325).as_relative()
		tween.parallel()
		tween.tween_property($Boss3Joint/Boss3Joint2 ,"rotation_degrees",(dir if left_side else -dir)*22.5,0.325)
		tween.parallel()
		tween.tween_property($Boss3Joint/Boss3Joint2/Boss3Joint3,"rotation_degrees",(dir if left_side else -dir)*45,0.325)
		tween.parallel()
		tween.tween_property($Boss3Joint/Boss3Joint2/Boss3Joint3/Boss3Joint4,"rotation_degrees",(dir if left_side else -dir)*22.5,0.325)

func aim():
	if self.hp>0:
		var tween
		var dir
		for j in 3:
			tween=get_tree().create_tween()
			dir=Vector2.RIGHT.rotated($Boss3Joint.rotation)
			var target=(level.bill.global_position-$Boss3Joint.global_position).normalized()
			var angle=abs(dir.angle_to(target)) #calculating the angle b/w bill and arm
			var cur=$Boss3Joint/Boss3Joint2
			tween.tween_property($Boss3Joint,"rotation",(-1 if self.left_side else 1)*angle,1.0 if j==0 else 0.5).as_relative()
			for i in 3:
				tween.parallel()
				tween.tween_property(cur,"rotation_degrees",0,1.0)
				cur=cur.get_child(0)
			await get_tree().create_timer(0.5).timeout
		await get_tree().create_timer(0.5).timeout
		tween.kill()
		shoot_projectile()
		tween=get_tree().create_tween()
		tween.tween_property($Boss3Joint,"rotation_degrees",225 if left_side else 315,1.125)
		jiggle(tween)
	
func death():
	await super()
	joint=$Boss3Joint/Boss3Joint2/Boss3Joint3/Boss3Joint4/Boss3End
	while joint!=$Boss3Joint:
		joint.play("blast")
		joint=joint.get_parent()
	joint.play("blast")
	await joint.animation_finished
	self.queue_free()
	
func shoot_projectile():
	var dir=(level.bill.global_position-self.global_position).normalized()
	var projectile=level.Projectile.instantiate()
	projectile.dir=dir
	self.get_parent().add_child(projectile)
	projectile.global_position=$Boss3Joint/Boss3Joint2/Boss3Joint3/Boss3Joint4/Boss3End.global_position
