extends EnemyBullet

var velocity:Vector2

func _ready() -> void:
	velocity=Vector2(-randf()*160,-98)

func _process(delta: float) -> void:
	self.velocity.y+=Global.GRAVITY*delta
	self.global_position+=self.velocity*delta

func _on_body_entered(body: Node2D) -> void:
	if body is TileMapLayer and self.global_position.y>192:
		var blast=get_parent().blast.instantiate()
		blast.global_position=self.global_position
		get_parent().call_deferred("add_child",blast)
		self.queue_free()
