extends Level
class_name  HLevel

var max_lvl_x:int
var time:=5.0

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	super(delta)
	if bill.global_position.x>self.get_node("CameraFollower").global_position.x-80 and bill.global_position.x<max_lvl_x:
		self.get_node("CameraFollower").global_position.x=bill.global_position.x+80

func on_start_timer():
	if self.has_node("BackPackTimer"):
		self.get_node("BackPackTimer").start(time)
	
func on_stop_timer():
	time=self.get_node("BackPackTimer").time_left
	self.get_node("BackPackTimer").stop()
