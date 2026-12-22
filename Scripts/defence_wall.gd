extends AreaBoss
@onready var canon1=level.get_node("Enemies/Canon1/CanonTimer")
@onready var canon2=level.get_node("Enemies/Canon2/CanonTimer")

signal stage_clear

var base_hp=32
var points=10000

func activate():
	canon1.start(3.0)
	canon2.start(4.0)

func death():
	set_tile()
	await super()
	$JumpPoint.set_collision_mask_value(4,true)
	stage_clear.emit()
	
func set_tile():
	var u=7
	var v=6
	for x in range(0,7,2):
		for y in range(0,3,2):
			for i in 2:
				for j in 2:
					$Lower.set_cell(Vector2i(x+i,y+j),0,Vector2i(u+x+i,v+y+j))
					var blast=load("res://Scenes/blasts.tscn").instantiate()
					blast.global_position=$Lower.to_global($Lower.map_to_local(Vector2i(x+i,y+j)))
					blast.play("red")
					blast.connect("animation_finished",func():
						blast.queue_free())
					level.add_child(blast)
			await get_tree().create_timer(0.1).timeout
	$Lower.set_cell(Vector2i(7,3),0,Vector2i(13,10))

func _on_jump_point_body_entered(_body: Node2D) -> void:
	level.bill.velocity.y=-400
	await get_tree().create_timer(0.1).timeout
	level.bill.get_node("StateMachine/Jump").enter()

func _on_ground_point_body_entered(_body: Node2D) -> void:
	level.bill.get_node("StateMachine/Run").enter()
