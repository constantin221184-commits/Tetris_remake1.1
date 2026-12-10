extends Node

@onready var tetromino_land_sound: AudioStreamPlayer = $Tetromino_land_sound
@onready var finish_sound: AudioStreamPlayer = $Finish_sound
@onready var main_music: AudioStreamPlayer = $Main_music
@onready var change_sound: AudioStreamPlayer = $ChangeSound
@onready var confirm_sound: AudioStreamPlayer = $ConfirmSound
@onready var rotate_block_sound: AudioStreamPlayer = $Rotate_block_sound
@onready var restart_sound: AudioStreamPlayer = $Restart_sound
@onready var death_sound: AudioStreamPlayer = $DeathSound


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
