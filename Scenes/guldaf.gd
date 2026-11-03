extends AreaEnemy
@onready var upper: AnimatedSprite2D = $Body/Upper
@onready var lower: AnimatedSprite2D = $Body/Lower
@onready var marker: Marker2D = $Marker2D
@onready var marker2: Marker2D = $Marker2D2
@onready var bg_music: AudioStreamPlayer2D = $"../CameraFollower/BgMusic"


signal stage_clear

const UFO:=preload("res://Scenes/ufo.tscn")
const bossbullet:=preload("res://Scenes/bullet_7.tscn")
var mark:=false
var base_hp:=32
var points:=15000

var bullets:=0

func activate():
	await get_tree().create_timer(1.5).timeout
	self.global_position=Vector2(randf_range(4829,4979),randf_range(31,112))
	$Body.visible=true
	upper.play("Open")
	if !upper.animation_finished.is_connected(launch_ufos):
		upper.animation_finished.connect(launch_ufos)
	lower.play_backwards("fade")
	lower.animation_finished.connect(func():
		lower.play("default"))
	await upper.animation_finished
	self.set_collision_layer_value(6,true)
	$ShootTimer.start(0.5)


func _on_shoot_timer_timeout() -> void:
	var bullet=bossbullet.instantiate()
	bullet.dir=Vector2.DOWN
	$UFOs.call_deferred("add_child",bullet)
	bullets+=1
	if bullets>=8:
		bullets=0
		$ShootTimer.stop()

func launch_ufos():
	if self.hp>0:
		var markers=[marker.global_position,marker2.global_position]
		for i in 8:
			if self.hp>0:
				var ufo=UFO.instantiate()
				ufo.position=$UFOs.to_local(markers[int(mark)])
				ufo.direction=sign(markers[int(mark)].x-self.global_position.x)
				$UFOs.add_child(ufo)
				mark=!mark
				await get_tree().create_timer(0.5).timeout
		await get_tree().create_timer(1.0).timeout
		upper.play_backwards("Open")
		upper.animation_finished.disconnect(launch_ufos)
		await upper.animation_finished
		$Body.visible=false
		self.set_collision_layer_value(6,false)
		if self.hp>0:
			activate()
	
func death():
	super()
	bg_music.stop()
	$DmgSnd.stream=load("res://Sounds/major-explosion.mp3")
	$Body.process_mode=Node.PROCESS_MODE_DISABLED
	$DmgSnd.play()
	get_parent().bill.direction.x=0
	level.bill.has_control=false
	$UFOs.queue_free()
	$ShootTimer.stop()
	self.set_collision_layer_value(6,false)
	for y in 2:
		for x in 2:
			var blast=level.blast.instantiate()
			blast.position=Vector2(-13.25+x*40.25,-13.25+y*40.25)
			self.add_child(blast)
			await get_tree().create_timer(0.5).timeout
	$Body.visible=false
	stage_clear.emit()
