extends HLevel
@onready var boss: AreaEnemy = $FinalGate
const abb:=preload("res://Scenes/acuba_big_bullet.tscn")
const asb:=preload("res://Scenes/acuba_smol_bullet.tscn")

const bullet=preload("res://Scenes/bullet_6.tscn")


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	super()
	max_lvl_x=3680
	bill.connect("timer_start",on_start_timer)
	bill.connect("timer_stop",on_stop_timer)
	boss.connect("stage_clear",finish_stage)

@warning_ignore("unused_parameter")
func _on_capsule_trigger_1_body_entered(body: Node2D) -> void:
	spawn_capsule(144,Global.Weapons.F)
	$CapsuleTriggers/CapsuleTrigger1.queue_free()


@warning_ignore("unused_parameter")
func _on_capsule_trigger_2_body_entered(body: Node2D) -> void:
	spawn_capsule(144,Global.Weapons.R)
	$CapsuleTriggers/CapsuleTrigger2.queue_free()


@warning_ignore("unused_parameter")
func _on_capsule_trigger_3_body_entered(body: Node2D) -> void:
	spawn_capsule(64,Global.Weapons.M)
	$CapsuleTriggers/CapsuleTrigger3.queue_free()


@warning_ignore("unused_parameter")
func _on_capsule_trigger_4_body_entered(body: Node2D) -> void:
	spawn_capsule(144,Global.Weapons.S)
	$CapsuleTriggers/CapsuleTrigger4.queue_free()


func _on_claw_trigger_1_body_entered(body: Node2D) -> void:
	if body==bill:
		$Claws/ClawTrigger1.queue_free()
		for claw in $Claws/ClawSet1.get_children():
			claw.activate()
			await get_tree().create_timer(0.1*claw.length+0.05).timeout


func _on_claw_trigger_2_body_entered(body: Node2D) -> void:
	if body==bill:
		$Claws/ClawTrigger2.queue_free()
		for claw in $Claws/ClawSet2.get_children():
			claw.activate()
			await get_tree().create_timer(0.1*claw.length+0.05).timeout


func _on_claw_trigger_3_body_entered(body: Node2D) -> void:
	if body==bill:
		$Claws/ClawTrigger3.queue_free()
		for claw in $Claws/ClawSet3.get_children():
			claw.activate()
			await get_tree().create_timer(0.05*claw.length+0.1).timeout


func _on_claw_trigger_4_body_entered(body: Node2D) -> void:
	if body==bill:
		$Claws/ClawTrigger4.queue_free()
		for i in $Claws/ClawSet4.get_child_count():
			var claw=$Claws/ClawSet4.get_child(-1-i)
			claw.activate()
			await get_tree().create_timer(0.1*claw.length+0.05).timeout


func _on_claw_trigger_5_body_entered(body: Node2D) -> void:
	if body==bill:
		$Claws/ClawTrigger5.queue_free()
		for i in $Claws/ClawSet5.get_child_count():
			var claw=$Claws/ClawSet5.get_child(-1-i)
			claw.activate()
			await get_tree().create_timer(0.1*claw.length+0.05).timeout


func _on_claw_trigger_6_body_entered(body: Node2D) -> void:
	if body==bill:
		$Claws/ClawTrigger6.queue_free()
		for i in $Claws/ClawSet6.get_child_count():
			var claw=$Claws/ClawSet6.get_child(-1-i)
			claw.activate()
			await get_tree().create_timer(0.1*claw.length+0.05).timeout


func _on_claw_trigger_7_body_entered(body: Node2D) -> void:
	if body==bill:
		$Claws/ClawTrigger7.queue_free()
		for i in $Claws/ClawSet7.get_child_count():
			var claw=$Claws/ClawSet7.get_child(-1-i)
			claw.activate()
			await get_tree().create_timer(0.1*claw.length+0.25).timeout


func _on_claw_trigger_9_body_entered(body: Node2D) -> void:
	if body==bill:
		$Claws/ClawTrigger9.queue_free()
		for j in 2:
			@warning_ignore("integer_division")
			for i in $Claws/ClawSet9.get_child_count()/2:
				var claw=$Claws/ClawSet9.get_child(2*i+j)
				claw.activate()
			await get_tree().create_timer(0.9).timeout

func finish_stage():
	bill.direction.x=1
	$CameraFollower/BgMusic.stream=load("res://Sounds/area-clear.mp3")
	$CameraFollower/BgMusic.play()
	$StaticBody2D.queue_free()
