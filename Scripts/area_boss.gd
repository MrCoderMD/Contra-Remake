extends AreaEnemy
class_name AreaBoss
@onready var bg_music: AudioStreamPlayer2D = $"../../CameraFollower/BgMusic"

signal stage_clear

func death():
	await super()
	level.get_node("CameraFollower/BgMusic").stop()
	level.bill.has_control=false
	level.bill.direction.x=0
	if level is HLevel:
		$StaticBody2D.queue_free()
	for enemy in level.get_node("Enemies").get_children():
		if enemy is AreaEnemy or enemy is SolidEnemy:
			if enemy!=self:
				enemy.death()
		else:
			level.get_node("Enemies").call_deferred("remove_child",enemy)
	$DmgSnd.stream=load("res://Sounds/base-explosion.mp3")
	$DmgSnd.play()
	await self.death_function()
	await $DmgSnd.finished
	stage_clear.emit()
	
func death_function():
	pass
