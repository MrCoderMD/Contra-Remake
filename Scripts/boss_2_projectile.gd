extends AreaEnemy

var dir:Vector2
const SPEED:=200
var base_hp=1
var points=0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	super()
	dir=(level.bill.global_position-self.global_position).normalized()
	await get_tree().create_timer(0.2).timeout
	$Sprite2D.region_rect=Rect2(215,137,31,31)
	self.set_collision_layer_value(6,true)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	global_position+=dir*SPEED*delta


func death():
	self.set_collision_layer_value(6,false)
	var blast=level.blast.instantiate()
	blast.global_position=self.global_position
	level.add_child(blast)
	self.queue_free()
