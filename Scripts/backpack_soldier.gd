extends SolidEnemy

@onready var anim=$AnimatedSprite2D
@onready var ray=$RayCast2D
@onready var state:State=$StateMachine/Jump

var points:=100

func _ready() -> void:
	await get_tree().physics_frame
	base_hp=1
	direction=-1

func _physics_process(delta: float) -> void:
	super(delta)
	state.process_physics(delta)
	state.process_frame(delta)


func _on_hit_box_body_entered(body: CharacterBody2D) -> void:
	if body!=self:
		body.death()


func death():
	super()
	self.velocity=Vector2.ZERO
	self.direction=0
	self.set_collision_layer_value(2,false)
	$HitBox.set_collision_mask_value(3,false)
	anim.play("blast")
	await anim.animation_finished
	self.queue_free()
