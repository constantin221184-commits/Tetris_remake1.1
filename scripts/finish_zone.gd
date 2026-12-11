extends Area2D


@export var next_level: PackedScene
@onready var timer: Control = $"../Timer"


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		Sfx.finish_sound.play()
		
		# szene wechseln
		if next_level != null:
			await get_tree().process_frame
			get_tree().change_scene_to_packed(next_level)
			if timer != null:
				timer.stop_timer()
		else:
			print("next level is null!: " + str(next_level))
	
	
