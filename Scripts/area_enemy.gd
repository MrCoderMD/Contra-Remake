class_name AreaEnemy
extends Area2D

@onready var hp:int=self.base_hp*Global.difficulty
@onready var level=self.get_parent().get_parent()

func _ready() -> void:
	var sound=Config.load_game_settings()
	if self.has_node("DmgSnd"):
		self.get_node("DmgSnd").volume_linear=sound["sfx_volume"]*0.01

func damage():
	if self.hp>1:
		if self.has_node("DmgSnd"):
			$DmgSnd.play()
	self.hp-=1
	if hp==0:
		death()
		
func death():
	Global.score+=self.points
	if Global.score>Global.hiscore:
		Global.hiscore=Global.score
	self.set_collision_layer_value(6,false)
	if self.has_node("DmgSnd"):
		$DmgSnd.stream=load("res://Sounds/enemy_death.wav")
		$DmgSnd.play()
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
