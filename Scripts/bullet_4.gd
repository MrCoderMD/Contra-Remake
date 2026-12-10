extends Node2D
@onready var bullet=$bullet1
var radii:int
var dir:Vector2
var bull_dir:=89
var vel:Vector2
var SPEED:int
@onready var bill=self.get_parent().get_parent().bill

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if bill.player_type==1:
		if bill.direction.y>0:
			if bill.direction.x==0:
				self.base_y=112
			else:
				self.base_y=104
		elif bill.is_on_floor():
			self.base_y=104
		elif !bill.is_on_floor():
			self.base_y=88
	radii=bullet.position.y # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	bull_dir-=120
	if bull_dir==360:
		bull_dir=0
	vel=Vector2(sin(bull_dir*PI/180),cos(bull_dir*PI/180))
	if bullet==null:
		self.queue_free()
		return
	bullet.position=vel*radii
	self.global_position+=dir*SPEED*delta
	


func _on_bullet_1_body_entered(body: CharacterBody2D) -> void:
	if body is SolidEnemy:
		body.damage() # Replace with function body.
		self.call_deferred("queue_free")


func _on_bullet_1_area_entered(area: Area2D) -> void:
	if area is AreaEnemy:
		area.damage()
		self.call_deferred("queue_free")
