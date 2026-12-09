extends AreaEnemy
@onready var anim: AnimatedSprite2D = $AnimatedSprite2D

var base_hp:=55+Global.weapon*12
var points:=10000
const Bundle=preload("res://Scenes/bundle.tscn")

func _on_trigger_body_entered(_body: Node2D) -> void:
	$Timer.start(1.0)
	set_collision_layer_value(6,true)
	$Trigger.queue_free()

func _on_timer_timeout() -> void:
	if $AnimatedSprite2D.animation!="dead":
		var aliens=randi()%2+1
		for i in aliens:
			var bundle=Bundle.instantiate()
			bundle.position=$Marker2D.position
			add_child(bundle)
			await get_tree().create_timer(0.5).timeout
		$Timer.start(aliens)

func death():
	await super()
	$AnimatedSprite2D.stop()
	$Timer.stop()
	for i in randi_range(5,8):
		var blast=level.blast.instantiate()
		blast.position=Vector2(-randf_range(0,128),randf_range(0,96))
		add_child(blast)
		await get_tree().create_timer(0.25).timeout
	$AnimatedSprite2D.play("dead")
	remove_child($AlienBlock)
