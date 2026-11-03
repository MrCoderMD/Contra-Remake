extends RigidBody2D

@onready var hp:=5*Global.difficulty
var is_falling:=false
var timer:=0.0


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Sprite2D.scale=Vector2.ZERO
	var tween=get_tree().create_tween()
	tween.tween_property($Sprite2D,"scale",Vector2.ONE,1.5)
	await tween.finished
	tween.kill()
	self.gravity_scale=1.0
	self.is_falling=true

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if self.is_falling:
		if self.linear_velocity.y<0:
			if self.get_collision_mask_value(1):
				self.set_collision_mask_value(1,false)
				$Recollide.start(0.5)

func _on_recollide_timeout() -> void:
	self.set_collision_mask_value(1,true)


func _on_invert_timeout() -> void:
	$Sprite2D.rotation_degrees+=90


func damage() -> void:
	hp-=1
	$DmgSnd.play()
	if hp<=0:
		var blast=get_tree().current_scene.stage.blast.instantiate()
		blast.global_position=self.global_position
		get_tree().current_scene.stage.add_child(blast)
		self.queue_free()
