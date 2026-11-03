extends HLevel

const bullet=preload("res://Scenes/bullet_6.tscn")
const abb:=preload("res://Scenes/acuba_big_bullet.tscn")
const asb:=preload("res://Scenes/acuba_smol_bullet.tscn")

@onready var boss=$Guldaf

func _ready() -> void:
	max_lvl_x=4944
	super() # Replace with function body.
	resume_music()
	bill.connect("timer_start",on_start_timer)
	bill.connect("timer_stop",on_stop_timer)
	$Guldaf.connect("stage_clear",finish_stage)
	
func _process(delta: float) -> void:
	super(delta)


func _on_visible_on_screen_enabler_2d_2_screen_entered() -> void:
	$Enemies/Dogra.entry()


func _on_visible_on_screen_enabler_2d_3_screen_entered() -> void:
	$Enemies/Dogra2.entry()


func _on_capsule_trigger_1_body_entered(body: Node2D) -> void:
	if body==bill:
		spawn_capsule(120,Global.Weapons.R)
		$CapsuleTriggers/CapsuleTrigger1.call_deferred("queue_free")
	
func _on_capsule_trigger_2_body_entered(body: Node2D) -> void:
	if body==bill:
		spawn_capsule(40,Global.Weapons.R)
		spawn_capsule(120,Global.Weapons.BOMB)
		spawn_capsule(200,Global.Weapons.S)
		$CapsuleTriggers/CapsuleTrigger2.call_deferred("queue_free")

func finish_stage():
	for x in 2:
		for y in 4:
			$ForegroundTile.set_cell(Vector2i(314+x,7+y),0,Vector2i(18+x,y))
	for i in 3:
		var boom=blast.instantiate()
		boom.global_position=to_global($ForegroundTile.map_to_local(Vector2i(315,8+i)))
		add_child(boom)
	await get_tree().create_timer(2.0).timeout
	$CameraFollower/BgMusic.stream=load("res://Sounds/area-clear.mp3")
	$CameraFollower/BgMusic.play()
	$StaticBody2D.queue_free()
	bill.direction.x=1
