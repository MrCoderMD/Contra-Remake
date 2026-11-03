extends SolidEnemy

@onready var anim=$AnimatedSprite2D
@onready var ray=$RayCast2D
@onready var state:State=$StateMachine/Jump
@onready var marker: Marker2D = $Marker2D
@onready var shoot_timer: Timer = $ShootTimer
@onready var collision: CollisionShape2D = $CollisionShape2D


enum Action{RUN,SHOOT,CLONE}
@onready var Action_Probability={
	#Action.RUN:(20*pow(Global.level-7,2)/9)-20,
	#Action.SHOOT:80-(20*pow(Global.level-7,2)/9.0)-max(0,40*log(float(Global.level-3))/log(4.0)),
	#Action.CLONE:max(0,40*log(float(Global.level-3))/log(4.0))
	Action.RUN:0,
	Action.SHOOT:100,
	Action.CLONE:0
}

var action:Action

var ref:SolidEnemy
var is_clone:=false
var points:=100
var base_hp=1

func _ready() -> void:
	await get_tree().physics_frame
	var bill=level.bill
	direction=sign(bill.global_position.x-self.global_position.x)
	if self.is_clone:
		action=Action.RUN
	else:
		var probability=randf_range(0.0,100.0)
		if probability<Action_Probability[Action.RUN]:
			action=Action.RUN
		elif probability<Action_Probability[Action.SHOOT]:
			action=Action.SHOOT
		else:
			action=Action.CLONE
	marker.position.x=direction*13
	
func _physics_process(delta: float) -> void:
	super(delta)
	if direction!=0:
		anim.flip_h=(direction<0)
	state.process_physics(delta)
	state.process_frame(delta)

func death():
	super()
	self.velocity=Vector2.ZERO
	self.direction=0
	self.set_collision_layer_value(6,false)
	anim.play("blast")
	await anim.animation_finished
	self.queue_free()


func _on_shoot_timer_timeout() -> void:
	$StateMachine/Shoot.enter()
