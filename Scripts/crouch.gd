extends State
@onready var level=get_tree().current_scene.stage

func enter():
	$"../../AnimatedSprite2D". play("to_crouch")
	await $"../../AnimatedSprite2D".animation_finished
	parent.state=self
	$"../../Marker2D".position=Vector2(-12,4.5)
	var bullet=load("res://Scenes/bullet_5.tscn").instantiate()
	bullet.dir=Vector2(-1,0)
	level.get_node("Enemies").call_deferred("add_child",bullet)
	bullet.global_position=$"../../Marker2D".global_position
	$"../../CollisionShape2D".shape.size.y=15
