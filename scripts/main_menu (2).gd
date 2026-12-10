extends Node2D

@export var main_menu: String = "res://scenes/main_menu.tscn"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	GameHud.visible = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouse or event is InputEventMouseButton:
		return
		
	if main_menu != null:
		get_tree().change_scene_to_file(main_menu)
	else:
		print("Main menu is null!")
		
	
