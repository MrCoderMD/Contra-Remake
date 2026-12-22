extends PlayerBullet

var texture:bool=false

func _on_timer_timeout() -> void:
	$Sprite2D.texture=load("res://Images/bullet3_"+str(int(texture)+1)+".png")
	texture=true if !texture else true
