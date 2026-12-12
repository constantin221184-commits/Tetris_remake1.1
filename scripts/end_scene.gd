extends Control

@onready var wait_time: Timer = $Wait_time

var can_skip : bool = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	GameHud.visible = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouse or event is InputEventMouseButton:
		return
		
	if can_skip:
		get_tree().change_scene_to_file("res://scenes/main_menu.tscn")
	


func _on_wait_time_timeout() -> void:
	can_skip = true
