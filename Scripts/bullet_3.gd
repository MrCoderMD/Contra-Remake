extends PlayerBullet

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	super()
	await get_tree().create_timer(0.25).timeout
	if self:
		$Sprite2D.texture=load("res://Images/bullet3_1.png") # Replace with function body.
		await get_tree().create_timer(0.25).timeout
		if self:
			$Sprite2D.texture=load("res://Images/bullet3_2.png") # Replace with function body.
