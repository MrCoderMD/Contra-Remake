extends AreaEnemy
class_name AreaBoss
@onready var bg_music: AudioStreamPlayer2D = $"../../CameraFollower/BgMusic"

func death():
	await super()
	level.bill.direction=Vector2.ZERO
	level.bill.has_control=false
	bg_music.stop()
	$DmgSnd.stream=load("res://Sounds/base-explosion.mp3")
	$DmgSnd.play()
	$StaticBody2D.queue_free()
	for i in 2:
		for enemy in level.get_node("Enemies").get_children():
			if enemy is AreaEnemy or enemy is SolidEnemy:
				if enemy!=self:
					enemy.death()
			else:
				level.get_node("Enemies").call_deferred("remove_child",enemy)
	await $DmgSnd.finished
	await get_tree().create_timer(1.0).timeout
