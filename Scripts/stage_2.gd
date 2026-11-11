extends Pseudo3d


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	super()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	super(delta)


func _on_bullet_kill_zone_area_entered(area: Area2D) -> void:
	area.queue_free()
