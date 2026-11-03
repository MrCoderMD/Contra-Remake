extends AreaEnemy
@onready var door: AnimatedSprite2D = $Door
@onready var timer: Timer = $Timer
@onready var destroi: AreaEnemy = $Destroi
@onready var destroi_2: AreaEnemy = $Destroi2

var base_hp:=1
var points:=15000

signal stage_clear

func activate():
	$Destroi.shoot_timer.start(3.0)
	$Destroi2.shoot_timer.start(5.0)
	$Timer.start(3.0)
	set_collision_layer_value(6,true)

func _on_timer_timeout() -> void:
	door.visible=true
	door.play("open")
	await door.animation_finished
	@warning_ignore("integer_division")
	for i in randi()%3+1:
		var backpack=get_parent().BackPack.instantiate()
		backpack.position=to_local(Vector2(3848,128))
		await get_tree().create_timer(0.5).timeout
		$Soldiers.add_child(backpack)
	door.play_backwards("open")
	await door.animation_finished
	await get_tree().create_timer(0.2).timeout
	door.visible=false
	timer.start(5.0)

func death():
	super()
	set_collision_layer_value(6,false)
	get_parent().get_node("CameraFollower/BgMusic").stop()
	level.bill.has_control=false
	$Timer.stop()
	$Soldiers.queue_free()
	if !destroi.is_dead:
		destroi.death()
	if !destroi_2.is_dead:
		destroi_2.death()
	$Door.play("dead")
	$Door.visible=true
	$Door.position=Vector2(-48,133)
	for i in 2:
		var blast=level.blast.instantiate()
		blast.position=Vector2(-48,117+i*32)
		add_child(blast)
	$DmgSnd.stream=load("res://Sounds/base-explosion.mp3")
	$DmgSnd.play()
	await $DmgSnd.finished
	stage_clear.emit()
