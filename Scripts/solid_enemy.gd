class_name SolidEnemy
extends CharacterBody2D

var direction:int
@onready var hp:int=self.base_hp*Global.difficulty
@onready var level=get_tree().current_scene.stage

const SPEED = 75.0
const JUMP_VELOCITY = -300.0

func _physics_process(delta: float) -> void:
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
	if hp<=0:
		death()
		
func death():
	Global.score+=self.points
	if Global.score>Global.hiscore:
		Global.hiscore=Global.score
