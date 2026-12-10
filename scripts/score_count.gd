extends Node

@export var levels: Array = GameHud.levels

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if levels != null:
		print(levels)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
