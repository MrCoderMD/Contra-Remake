extends Control

func _ready() -> void:
	var lavel=load("res://Scenes/stage_"+str(Global.level)+".tscn").instantiate()
	$SubViewportContainer/SubViewport.add_child(lavel)
	$Label.visible=Config.load_game_settings()["fps"]

func _process(_delta: float) -> void:
	if $Label.visible:
		$Label.text="FPS:"+str(Engine.get_frames_per_second())
	if Input.is_action_just_pressed("ui_cancel"):
		var pause=load("res://Scenes/pause_menu.tscn").instantiate()
		add_child(pause)
		get_tree().paused=true
