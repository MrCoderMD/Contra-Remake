extends Sprite2D

func ruin():
	var anim=$"../../CannonAnimate".get_animation("animate_cannon")
	if anim.track_get_path(0)==NodePath("Cannon2/Sprite2D:region_rect"):
		anim.remove_track(0)
	if anim.track_get_path(0)==NodePath("Cannon2/Sprite2D:position"):
		anim.remove_track(0)
	region_rect=Rect2(133,85,28,9)
