extends State

func enter():
	if parent.state not in [$"../Prone",$"../Death"]:
		parent.velocity.y = parent.JUMP_VELOCITY
	parent.lower.visible=false
	parent.upper.play("jump")
	if parent.player_type==1:
		parent.base_y=90
		parent.level.get_node("CameraFollower/BulletKillZone/CollisionShapeJump").disabled=false
	parent.state=self
	if parent.get_node("ReCollide"):
		parent.set_collision_mask_value(1,false)
		parent.get_node("ReCollide").start(0.25)
		parent.timer_start.emit()
	parent.collisionJump.disabled=false

func process_physics(delta:float):
	if !parent.is_on_floor():
		parent.velocity.y+=Global.GRAVITY*delta
		parent.velocity.y=clamp(parent.velocity.y,parent.JUMP_VELOCITY,-parent.JUMP_VELOCITY) #Limiting vertical speed in air
		
	else:
		parent.lower.visible=true
		parent.collisionJump.disabled=true
		parent.collisionStand.disabled=false
		if parent.player_type==1:
			parent.level.get_node("CameraFollower/BulletKillZone/CollisionShapeJump").disabled=true
		$"../Idle".enter()
