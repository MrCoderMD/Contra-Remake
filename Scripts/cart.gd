extends SolidEnemy

@export var stationary:bool=false

var base_hp:=1
var points:=500

func _ready() -> void:
	direction=0
	if stationary:
		self.set_collision_layer_value(4,true)

func _physics_process(delta: float) -> void:
	if !is_on_floor():
		velocity.y+=Global.GRAVITY*delta
	
	if self.direction:
		self.velocity.x = self.direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()



func _on_hitbox_body_entered(body: Node2D) -> void:
	if body is TileMapLayer:
		self.direction*=-1

func death():
	super()
	var blast=level.blast.instantiate()
	blast.global_position=self.global_position
	level.add_child(blast)
	self.queue_free()


func _on_mover_body_entered(body: Node2D) -> void:
	if body==level.bill:
		self.set_collision_layer_value(4,true)
		self.direction=1
		


func _on_visible_on_screen_notifier_2d_screen_entered() -> void:
	if !stationary:
		direction=-1


func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	if level.bill.direction.x==0:
		self.global_position.x+=320
	
