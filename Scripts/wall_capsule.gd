extends Area2D

@export var weapon:Global.Weapons
@onready var anim=$AnimatedSprite2D
@onready var level=get_tree().current_scene.stage

var is_opened:=false
var count:=0

# Activate the capsule when it enters the area
func _on_visible_on_screen_notifier_2d_screen_entered() -> void:
	$Activate.start(3.0) # Replace with function body.

# Changing its state
func _on_activate_timeout() -> void:
	if !self.is_opened:
		anim.play("opening")
		await anim.animation_finished
		self.is_opened=!self.is_opened
	else:
		self.is_opened=!self.is_opened
		anim.play_backwards("opening")
	self.set_collision_mask_value(4,self.is_opened)
	anim.play("open" if self.is_opened else "closed")
	$Activate.start(3.0) # Replace with function body.


func _on_area_entered(_area: Area2D) -> void:
	count+=1
	if count==1:
		self.set_collision_mask_value(4,false)
		$Activate.stop()
		var wp=load("res://Scenes/weapon.tscn").instantiate()
		await get_tree().process_frame
		wp.weapon=weapon
		wp.global_position=self.global_position
		level.call_deferred("add_child",wp)
		anim.play("blast") # Replace with function body.
		await anim.animation_finished
		self.queue_free()


func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	self.queue_free() # Replace with function body.
