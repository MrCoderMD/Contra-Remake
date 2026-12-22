extends AreaEnemy

enum Type{CROUCH,STAND}

@export var type:Type
@onready var anim=$AnimatedSprite2D
@onready var marker: Marker2D = $Marker2D
@onready var state=$StateMachine/Hidden
var final_state:State
var base_hp=1
var points:=500

func _ready() -> void:
	final_state=$StateMachine/Crouch if type==Type.CROUCH else $StateMachine/Stand
	$VisibleOnScreenNotifier2D.screen_entered.connect(func():
		$ChangeState.start(3.0))
	$VisibleOnScreenNotifier2D.screen_exited.connect(func():
		self.queue_free())
	
func _on_change_state_timeout() -> void:
	if state==$StateMachine/Hidden:
		final_state.enter()
		await get_tree().create_timer(0.5).timeout
		self.set_collision_layer_value(6,true)
	else:
		$StateMachine/Hidden.enter()
		await get_tree().create_timer(0.5).timeout
		self.set_collision_layer_value(6,false)
		
func death():
	$ChangeState.stop()
	await super()
	self.queue_free()
