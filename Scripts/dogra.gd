extends AreaEnemy
@onready var gun: Sprite2D = $Body/Gun

var tween:Tween
var base_hp:=71
var points:=5000
var move_on:=false

var rects=[Rect2(1,8,26,16),Rect2(97,25,26,16),Rect2(124,25,26,22)]
var markers=[Vector2(-48,-20),Vector2(-44,-8),Vector2(-41,-2)]
var offsety=[0,0,3]

func entry() -> void:
	tween=create_tween()
	tween.tween_property(self,"global_position:x",-160,4.0).as_relative()
	await tween.finished
	self.set_collision_layer_value(6,true)
	$AimInterval.start(1.0)
	$MoveOn.start(7.5)

func _on_aim_interval_timeout() -> void:
	if !move_on:
		var bill=level.get_node("Bill")
		var dir=(bill.global_position-$Pivot.global_position).normalized()
		var angle=(atan2(dir.y,dir.x)) #calculating the angle b/w bill and dogra
		if angle<0:
			angle=abs(angle)
		else:
			angle=2*PI-angle
		angle=max(PI,angle)+PI/16.0
		var index=int((angle-PI)*8/PI)
		angle=PI*(1+index/8.0)
		gun.region_rect=rects[index]
		$Marker2D.position=markers[index]
		gun.offset.y=offsety[index]
		for i in 3:
			await get_tree().create_timer(0.5).timeout
			var bullet=level.bullet.instantiate()
			bullet.global_position=$Marker2D.global_position
			level.call_deferred("add_child",bullet)
			bullet.dir=Vector2(cos(angle),-sin(angle))
		$AimInterval.start(1.0)

func _on_move_on_timeout() -> void:
	move_on=true
	$AimInterval.stop()
	if self.hp>0:
		if tween:
			tween.kill()
			tween=create_tween()
			tween.tween_property(self,"global_position:x",-256,7.0).as_relative()

func damage():
	super()
	if self.hp>47*Global.difficulty:
		$Body.modulate=Color(1.0,1.0,1.0,1.0)
	elif self.hp<47*Global.difficulty and self.hp>31*Global.difficulty:
		$Body.modulate=Color(0.823,0.342,0.016,1.0)
	elif self.hp<31*Global.difficulty and self.hp>15*Global.difficulty:
		$Body.modulate=Color(0.991,0.022,0.162,1.0)
	else:
		$Body.modulate=Color(0.462,0.031,0.014,1.0)
		
func death():
	await super()
	$AimInterval.stop()
	$DmgSnd.stream=load("res://Sounds/explode-2.mp3")
	$DmgSnd.play()
	if tween:
		tween.kill()
	self.set_collision_layer_value(6,false)
	for y in 2:
		for x in 2:
			var blast=level.blast.instantiate()
			blast.position=Vector2(-24+x*48,-16+y*32)
			self.add_child(blast)
			await get_tree().create_timer(0.5).timeout
	self.queue_free()
