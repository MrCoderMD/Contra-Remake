extends AreaEnemy

var base_hp:=55+Global.weapon*12
var points:=20000
signal stage_clear

func activate():
	var count=0
	for pod in $SpiderPods.get_children():
		pod.get_node("Timer").start(1+count)
		count+=1

func damage():
	super()
	$AnimatedSprite2D.modulate=Color(0.61,0.624,0.162)
	await get_tree().create_timer(0.25).timeout
	$AnimatedSprite2D.modulate=Color(1,1,1)

func death():
	if $SpiderPods.get_child_count()>0:
		for pod in $SpiderPods.get_children():
			pod.death()
			for spider in pod.get_children():
				if spider is AreaEnemy:
					spider.death()
	for i in randi_range(5,8):
		var blast=level.blast.instantiate()
		blast.position=Vector2(-randf_range(0,128),randf_range(0,144))
		add_child(blast)
		blast.get_node("Explode").stop()
		await get_tree().create_timer(0.25).timeout
	$AnimatedSprite2D.play("dead")
	await super()
