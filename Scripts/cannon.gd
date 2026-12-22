extends AreaEnemy
@export var ruin_rect:Rect2
@export var ruin_pos:Vector2
@onready var marker: Marker2D = $Marker2D

var	base_hp=16
var points=1000

signal bullet_spawn

func _on_canon_timer_timeout() -> void:
	if self.get_collision_layer_value(6):
		bullet_spawn.emit(marker.global_position) # Replace with function body.
		
func death():
	$CanonTimer.stop()
	await super()
	$AnimationPlayer.stop()
	$Sprite2D.region_rect=ruin_rect
	$Sprite2D.position=ruin_pos
