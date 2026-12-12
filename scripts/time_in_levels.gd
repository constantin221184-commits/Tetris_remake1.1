extends Node

var best_times : Array[String] = ["00:00:00", "00:00:00", "00:00:00", "00:00:00", "00:00:00", "00:00:00", "00:00:00", "00:00:00", "00:00:00", "00:00:00"]

var times_visible : bool = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	check_if_empty()



func set_time(level: int, time: float) -> void:
	var index = level - 1
	
	var hundred_time = time * 100 
	var rounded_time = round(hundred_time)
	
	time = rounded_time / 100
	
	var last_value = best_times[index]
	var current_value = format_time(time)
	
	if last_value != "00:00:00":
		if current_value < last_value:
			best_times[index] = format_time(time)
	else:
		best_times[index] = format_time(time)
	
	print(best_times[index])
	
	
	
func format_time(t: float) -> String:
	var msec := int(fmod(t, 1) * 100)
	var seconds := int(fmod(t, 60))
	var minutes := int(fmod(t, 3600) / 60)
	return "%02d:%02d:%02d" % [minutes, seconds, msec]

func check_if_empty() -> void:
	var is_empty = best_times.all(func(eintrag): return eintrag == "00:00:00")
	
	if is_empty:
		times_visible = false
	else:
		times_visible = true
