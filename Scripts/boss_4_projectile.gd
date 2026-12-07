extends AreaEnemy
@onready var anim: AnimatedSprite2D = $AnimatedSprite2D

var base_hp:=1
var velocity:Vector2
const SPEED:=100
var phase:=1
var vertex:Vector2
var dx:float
var curve_strength:float
const points:=100
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	velocity=(level.bill.global_position-self.global_position).normalized()*SPEED

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	self.global_position+=self.velocity*delta
	if self.global_position.y>=level.bill.global_position.y-32:
		if phase==1:
			self.vertex=level.bill.global_position
			self.curve_strength=(self.global_position.y-self.vertex.y)/pow(self.global_position.x-self.vertex.x,2)
			dx=self.global_position.x-self.vertex.x
			phase=2
		elif phase==2:
			var dy=self.curve_strength*pow(self.global_position.x-self.vertex.x,2)+self.vertex.y-self.global_position.y
			self.velocity=Vector2(-dx,dy).normalized()*SPEED
func death():
	self.set_collision_layer_value(5,false)
	self.velocity=Vector2.ZERO
	await super()
	self.queue_free()
