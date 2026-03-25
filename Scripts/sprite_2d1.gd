extends Sprite2D
func ruin():
	var anim=$"../../CannonAnimate".get_animation("animate_cannon")
	for i in 2:
		if anim.track_get_path(i)==NodePath("Cannon1/Sprite2D:region_rect"):
			anim.remove_track(i)
		if anim.track_get_path(i)==NodePath("Cannon1/Sprite2D:position"):
			anim.remove_track(i)
	region_rect=Rect2(113,84,20,8)
