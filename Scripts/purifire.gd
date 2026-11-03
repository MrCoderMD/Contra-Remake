extends Area2D

@export var length:int=0
@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D

func activate():
	$Flame3.play()
	self.set_collision_layer_value(5,true)
	self.make_sprite(Vector2(-8,0),Rect2(0,0,16,16))
	await get_tree().create_timer(0.05,false).timeout
	for i in length-2:
		self.make_sprite(Vector2(-8,16+i*16),Rect2(0,17,16,16))
		await get_tree().create_timer(0.4/float(self.length),false).timeout
	self.make_sprite(Vector2(-8,16*(length-1)),Rect2(0,33,16,16))
	await get_tree().create_timer(0.05,false).timeout
	await get_tree().create_timer(0.5,false).timeout
	self.retract()
	
func make_sprite(pos:Vector2,region:Rect2):
	var sprite=Sprite2D.new()
	sprite.centered=false
	sprite.position=pos
	sprite.texture=load("res://Images/purifire.png")
	sprite.region_enabled=true
	sprite.region_rect=region
	self.add_child(sprite)
	self.resize_collision()

func retract():
	for i in length:
		self.get_child(-1).queue_free()
		self.resize_collision()
		await get_tree().create_timer(float(0.4/length),false).timeout
	self.set_collision_layer_value(5,false)
	await get_tree().create_timer(1.0,false).timeout
	self.activate()
	
func resize_collision():
	var sprite_len=self.get_child_count()-2
	self.collision_shape_2d.shape.height=16*sprite_len
	self.collision_shape_2d.position.y=8*sprite_len
