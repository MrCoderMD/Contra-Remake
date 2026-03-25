extends RigidBody2D
@onready var anim=$AnimatedSprite2D
var weapon:Global.Weapons

var anims=["","m","s","l","f","r"]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	anim.play(anims[weapon]) # Replace with function body.


func _on_hitbox_body_entered(body: Node2D) -> void:
	if body.name == "Bill":
		if weapon!=5:
			Global.weapon=weapon
			body.fire_interval=Global.FireInterval[weapon]
		else:
			body.fire_interval/=(1.5)
		Global.score+=1000
		if Global.hiscore<Global.score:
			Global.hiscore=Global.score
		self.visible=false
		self.set_collision_layer_value(1,false)
		self.set_collision_mask_value(1,false)
		$AudioStreamPlayer2D.play()
		await $AudioStreamPlayer2D.finished
		self.queue_free() # Replace with function body.
