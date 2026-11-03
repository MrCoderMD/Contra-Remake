extends SolidEnemy

var speed:=100
var points:=0
@onready var level=get_tree().current_scene.stage

func _ready() -> void:
	base_hp=1

func _physics_process(delta: float) -> void:
	if is_on_wall():
		if not is_on_floor():
			velocity.y += Global.GRAVITY * delta
		else:
			direction*=-1
			self.set_collision_mask_value(4,false)
		
	if direction:
		velocity.x = direction * speed
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()

func death():
	var blast=level.blast.instantiate()
	blast.global_position=self.global_position
	level.call_deferred("add_child",blast)
	self.queue_free()
	
