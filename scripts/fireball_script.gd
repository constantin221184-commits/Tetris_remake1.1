extends Node2D

@export var should_spawn_fireballs: bool = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

var fireball = preload("res://scenes/Fireball.tscn")
@export var fireball_height_y: float = 2

@export var far_l : int = 219
@export var far_r : int = 1000


func _on_fireball_cooldown_timeout() -> void:
	if should_spawn_fireballs:
		if far_l != null and far_r != null:
				var fireball_instance = fireball.instantiate()
				add_child(fireball_instance)
				fireball_instance.global_position.y = fireball_height_y
				fireball_instance.global_position.x = randi_range(far_l, far_r)
