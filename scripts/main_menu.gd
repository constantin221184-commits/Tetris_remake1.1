extends Control

var multi: float = 0.7

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	GameHud.visible = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
	
func refresh_multi() -> void:
	
	if GameHud.score_multiply != null:
		GameHud.score_multiply = multi
