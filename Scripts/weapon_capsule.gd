extends Area2D

var weapon:Global.Weapons
var inity:float
var time:=0.0

func _ready() -> void:
	inity=self.global_position.y

func _process(delta: float) -> void:
	if $Sprite2D.animation!="blast":
		time+=3
		if time>=360:
			time=0
		self.global_position.x+=150*delta
		self.global_position.y=inity-sin(deg_to_rad(time))*16


func _on_area_entered(area: Area2D) -> void:
	area.queue_free()
	Global.score+=500
	if Global.hiscore<Global.score:
		Global.hiscore=Global.score
	self.set_collision_mask_value(4,false)
	var cap=load("res://Scenes/weapon.tscn").instantiate()
	cap.weapon=weapon
	cap.global_position=self.global_position
	get_tree().current_scene.stage.call_deferred("add_child",cap)
	$Sprite2D.play("blast")
	await $Sprite2D.animation_finished
	self.queue_free()
