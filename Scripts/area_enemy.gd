class_name AreaEnemy
extends Area2D

@onready var hp:int=self.base_hp*Global.difficulty
@onready var level=get_tree().current_scene.stage

func _ready() -> void:
	var sound=Config.load_game_settings()
	if self.has_node("DmgSnd"):
		self.get_node("DmgSnd").volume_linear=sound["sfx_volume"]*0.01

func damage():
	if self.hp>1:
		if self.has_node("DmgSnd"):
			$DmgSnd.play()
	self.hp-=1
	if hp<=0:
		death()
		
func death():
	Global.score+=self.points
	if Global.score>Global.hiscore:
		Global.hiscore=Global.score
