extends RigidBody2D

@onready var bill=get_tree().current_scene.stage.get_node("Bill")
@onready var level=get_tree().current_scene.stage

var init_x:=32
var final_x:int
var travel_distance:=120

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for i in 2:
		await get_tree().process_frame
	final_x=self.global_position.x-bill.global_position.x
	var distance=randi_range(final_x,init_x)
	var travel_time:float=(-linear_velocity.y+pow(pow(linear_velocity.y,2)+2*get_gravity().y*travel_distance,0.5))/get_gravity().y
	linear_velocity.x=-distance/travel_time # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(_delta: float) -> void:
	if linear_velocity.y==0:
		linear_velocity.x=0
		$AnimatedSprite2D.play("blast")
		await $AnimatedSprite2D.animation_finished
		self.queue_free()


func _on_hurt_box_body_entered(body: CharacterBody2D) -> void:
	body.death()
