extends PlayerBullet
var radii:int
var bull_dir:=-30

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	super()
	radii=$Sprite2D.position.y # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	bull_dir-=120
	if bull_dir==-390:
		bull_dir=-30
	$Sprite2D.position=12*Vector2(cos(deg_to_rad(bull_dir)),sin(deg_to_rad(bull_dir)))
	$CollisionShape2D.position=12*Vector2(cos(deg_to_rad(bull_dir)),sin(deg_to_rad(bull_dir)))
	self.global_position+=dir*SPEED*delta
