class_name SolidEnemy
extends CharacterBody2D

@onready var hp:int=self.base_hp*Global.difficulty
var direction:int
@onready var level=self.get_parent().get_parent()

const SPEED = 75.0
const JUMP_VELOCITY = -300.0

func _ready() -> void:
	for i in 2:
		await get_tree().process_frame

func _physics_process(delta: float) -> void:
	if self.hp>0:
		if not is_on_floor():
			velocity += get_gravity() * delta * cos(self.global_rotation)
			
		if direction:
			velocity.x = direction * SPEED
		else:
			velocity.x = move_toward(velocity.x, 0, SPEED)

		move_and_slide()

func damage():
	self.hp-=1
	if self.has_node("DmgSnd"):
		self.get_node("DmgSnd").play()
	if hp==0:
		death()
		
func death():
	self.velocity=Vector2.ZERO
	self.direction=0
	self.set_collision_layer_value(6,false)
	Global.score+=self.points
	if Global.score>Global.hiscore:
		Global.hiscore=Global.score
	if self.has_node("AnimatedSprite2D"):
		if self.anim.sprite_frames.has_animation("blast"):
			self.anim.play("blast")
			await self.anim.animation_finished
		else:
			var blast=level.blast.instantiate()
			blast.global_position=self.global_position
			level.add_child(blast)
	else:
		var blast=level.blast.instantiate()
		blast.global_position=self.global_position
		level.add_child(blast)
