extends Node

var best_times : Array[float] = [-1.0, -1.0, -1.0, -1.0, -1.0, -1.0, -1.0, -1.0, -1.0, -1.0]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func set_time(level: int, time: float) -> void:
	var index = level - 1
	
	var hundred_time = time * 100 
	var rounded_time = round(hundred_time)
	
	time = rounded_time / 100
	best_times[index] = time
	
	print(best_times)
	
