extends AreaBoss
@onready var anim: AnimatedSprite2D = $AnimatedSprite2D

var base_hp:=Global.weapon*12
var points:=20000

func activate():
	var count=0
	for i in 4:
		var pod=level.get_node("Enemies/SpiderPod"+str(i+1))
		pod.get_node("Timer").start(1+count)
		count+=1

func damage():
	super()
	$AnimatedSprite2D.modulate=Color(0.61,0.624,0.162)
	await get_tree().create_timer(0.25).timeout
	$AnimatedSprite2D.modulate=Color(1,1,1)

func death_function():
	for i in randi_range(5,8):
		var blast=level.blast.instantiate()
		blast.position=Vector2(-randf_range(0,128),randf_range(0,144))
		add_child(blast)
		blast.get_node("Explode").stop()
	$AnimatedSprite2D.play("dead")
