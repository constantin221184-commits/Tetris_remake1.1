extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


#------------------------------- TIMER ---------------------------------

@export var current_level: int

var time : float = 0.0
var minutes: int = 0
var seconds: int = 0
var msec: int = 0

func _process(delta: float) -> void:
	time += delta
	msec = fmod(time, 1) * 100
	seconds = fmod(time, 60)
	minutes = fmod(time, 3600) / 60
	$CanvasLayer/Panel/HBoxContainer/Minutes.text = "%02d:" % minutes
	$CanvasLayer/Panel/HBoxContainer/Seconds.text = "%02d:" % seconds
	$CanvasLayer/Panel/HBoxContainer/Msecs.text = "%02d" % msec

func stop_timer() -> void:
	TimeInLevels.set_time(current_level, time)
	
	set_process(false)
	
