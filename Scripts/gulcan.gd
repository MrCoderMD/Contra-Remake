extends AreaEnemy

@onready var sprite=$Sprite2D
@onready var level=get_tree().current_scene.stage
var base_hp=16
var points=500
var angles=[0,PI/6,PI/3]
var x={
	0.0:0,
	PI/6:32,
	PI/3:64
}
var dir

func _ready() -> void:
	base_hp=16
	await get_tree().process_frame
	sprite.region_enabled=true
	var height=[8,16,24,32]
	var offsety=[24,16,8,0]
	for i in 4:
		sprite.region_rect=Rect2(32,32,32,height[i])
		sprite.offset.y=offsety[i]
		await get_tree().create_timer(1.00/12).timeout

func find_angle():
	var bill=level.get_node("Bill")
	dir=(bill.global_position-self.global_position).normalized()
	var angle=(atan2(dir.y,dir.x)) #calculating the angle b/w bill and gulcan
	if angle<0:
		angle=abs(angle)
	else:
		angle=2*PI-angle
	angle=clamp(angle,2*PI/3,PI) #limiting angle b/w 120 and 180 degrees
	if angle >=11*PI/12: 
		return PI
	elif angle>=3*PI/4:
		return 5*PI/6
	else:
		return 2*PI/3
	
func _on_activate_timeout() -> void:
	var angle=find_angle() # Replace with function body.
	match angle:
		PI:
			$Sprite2D.region_rect=Rect2(0,32,32,32)
		5*PI/6:
			$Sprite2D.region_rect=Rect2(33,32,32,32)
		2*PI/3:
			$Sprite2D.region_rect=Rect2(65,32,32,32)
	$Marker2D.position=Vector2(cos(angle),-sin(angle))*24
	for i in 3:
		var bullet=load("res://Scenes/bullet_5.tscn").instantiate()
		level.get_node("Enemies").add_child(bullet)
		bullet.global_position=$Marker2D.global_position
		bullet.dir=Vector2(cos(angle),-sin(angle))
		await get_tree().create_timer(0.25).timeout

func death():
	super()
	$Activate.stop()
	sprite.visible=false
	self.set_collision_mask_value(2,false)
	$DmgSnd.stream=load("res://Sounds/explode-2.mp3")
	$DmgSnd.play()
	$DeathAnimation.visible=true
	$DeathAnimation.play("blast")
	await $DeathAnimation.animation_finished
	self.queue_free()
