extends AreaEnemy

var base_hp:=16
var points:=500

func _on_trigger_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D:
		$Trigger.queue_free()
		$AnimationPlayer.play("emerge")
		await $AnimationPlayer.animation_finished

func death():
	await super()
	$AnimationPlayer.play("blast")
	for i in 2:
		var blast=level.blast.instantiate()
		blast.position=Vector2(-16,-54+i*36)
		self.add_child(blast)
