extends State

enum Dead_End_Action{RUN,JUMP}
var Action_Probability={
	Dead_End_Action.RUN:33,
	Dead_End_Action.JUMP:33
}
var action:Dead_End_Action

func enter():
	parent.state=self
	if parent.anim.animation!="blast":
		parent.direction=-1 if parent.anim.flip_h else 1
		parent.marker.position=Vector2(13*parent.direction,-9)
		parent.anim.play("run")
		parent.ray.target_position.x=parent.direction*20
		if !parent.is_clone:
			if parent.action==1:
				parent.shoot_timer.start(1.0)
			elif parent.action==2:
				var clones=randi()%2+1
				for i in clones:
					parent.is_clone=true
					var clone=parent.duplicate()
					clone.is_clone=true
					clone.global_position=parent.global_position-Vector2(16,16)
					parent.get_parent().add_child(clone)
					await get_tree().create_timer(0.5).timeout

func process_physics(_delta:float):
	if parent.is_on_wall():
		parent.direction*=-1
		parent.marker.position.x*=-1
	if !parent.ray.is_colliding():
		if !parent.is_clone:
			if abs(parent.global_position.y-parent.level.bill.global_position.y)<8:
				Action_Probability[Dead_End_Action.RUN]=66
			else:
				Action_Probability[Dead_End_Action.JUMP]=66
			var step=randi()%100
			if step<Action_Probability[Dead_End_Action.RUN]:
				action=Dead_End_Action.JUMP
			else:
				action=Dead_End_Action.RUN
		else:
			action=Dead_End_Action.JUMP
		match action:
			Dead_End_Action.RUN:
				parent.direction*=-1
				parent.marker.position.x*=-1
				
			Dead_End_Action.JUMP:
				parent.shoot_timer.stop()
				$"../Jump".enter()
	else:
		Action_Probability[Dead_End_Action.RUN]=33
		Action_Probability[Dead_End_Action.JUMP]=33
