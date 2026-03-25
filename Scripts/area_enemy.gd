class_name AreaEnemy
extends Area2D

@onready var hp:int=self.base_hp*Global.difficulty

func _ready() -> void:
	var sound=Config.load_game_settings()
	if self.has_node("DmgSnd"):
		self.get_node("DmgSnd").volume_linear=sound["sfx_volume"]*0.01

func damage():
	self.hp-=1
	$DmgSnd.play()
	if hp<=0:
		death()
		
func death():
	Global.score+=self.points
	if Global.score>Global.hiscore:
		Global.hiscore=Global.score
