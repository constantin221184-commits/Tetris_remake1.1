extends AnimatedSprite2D


@onready var call_wait: Timer = $CallWait

var should_move: bool = false

@export var move_speed: int = 200
@onready var hit_area: Area2D = $HitArea


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if should_move:
		global_position.y += delta * move_speed


func _on_call_wait_timeout() -> void:
	self.play("idle")
	should_move = true
	


func _on_hit_area_body_entered(body: Node2D) -> void:
	explode()
	if body.is_in_group("player"):
		move_speed = 0
		
		Events.player_hit.emit()
		print("death")
		

func explode() -> void:
	
	self.play("explode")
	should_move = false
	hit_area.queue_free()


func _on_animation_finished() -> void:
	if should_move == false:
		queue_free()
