extends Area2D

var base_interval:=1.5
var base_length:=3.0
@export var length:int=2
@onready var collision: CollisionShape2D = $CollisionShape2D
@onready var retract_time:=self.base_interval*float(self.length)/self.base_length

func _ready() -> void:
	collision.shape=collision.shape.duplicate()

func activate():
	for i in length-2:
		var joint=Sprite2D.new()
		joint.texture=load("res://Images/claw_3.png")
		joint.region_enabled=true
		joint.region_rect=Rect2(0,16,16,16)
		joint.position.y=i*16
		joint.centered=false
		joint.offset.x=-8.0
		$Joints.add_child(joint)
		$End.position.y+=16
		self.make_collision(1)
		await get_tree().create_timer(0.05).timeout
	await get_tree().create_timer(0.2).timeout
	self.retract()
	
func make_collision(dir:int):
	self.collision.shape.size.y+=16*dir
	self.collision.position.y+=8*dir
	
func retract():
	for i in length-2:
		$Joints.get_child(-1).queue_free()
		$End.position.y-=16
		self.make_collision(-1)
		await get_tree().create_timer(0.05).timeout
	await get_tree().create_timer(self.get_parent().wait_time-0.05).timeout
	self.activate()
