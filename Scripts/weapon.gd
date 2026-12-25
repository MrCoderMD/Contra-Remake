extends CharacterBody2D
@onready var anim=$AnimatedSprite2D
var weapon:Global.Weapons

var anims=["f","m","l","s","r","b","bomb"]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	anim.play(anims[weapon-1]) # Replace with function body.
	velocity=Vector2(25,-100)*(1.0 if get_parent() is Pseudo3d else 2.5)
	
func _physics_process(delta: float) -> void:
	velocity.y+=Global.GRAVITY*delta
	if is_on_floor():
		velocity.x=0
	move_and_slide()

func _on_hitbox_body_entered(body: Node2D) -> void:
	if body.name == "Bill":
		if weapon==5:
			body.fire_interval/=(1.5)
		elif weapon==6:
			body.get_node("HurtBox").set_collision_layer_value(5,false)
			body.get_node("HurtBox").set_collision_mask_value(5,false)
			body.invincibility()
		elif weapon==7:
			var bomb=load("res://Scenes/bomb.tscn").instantiate()
			bomb.position=Vector2(-266.333,-120)
			self.get_parent().get_node("CameraFollower").call_deferred("add_child",bomb)
			var timer=get_tree().create_timer(1.0)
			timer.connect("timeout",func():
				bomb.queue_free())
		else:
			Global.weapon=weapon
			body.fire_interval=Global.FireInterval[weapon]
		Global.score+=1000
		if Global.hiscore<Global.score:
			Global.hiscore=Global.score
		self.visible=false
		self.set_collision_mask_value(1,false)
		$AudioStreamPlayer2D.play()
		await $AudioStreamPlayer2D.finished
		self.queue_free() # Replace with function body.
