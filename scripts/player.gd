extends CharacterBody2D


const SPEED = 300.0
const JUMP_VELOCITY = -400.0

@onready var check_block_above_area: Area2D = $Check_block_above_area
@onready var wait_timer: Timer = $Check_block_above_area/WaitTimer

@onready var player_sprite: AnimatedSprite2D = $Player_sprite

var head_clear: bool = true
var spawn_pos: Vector2

var can_move : bool = true

var is_moving: bool = false
func _ready() -> void:
	spawn_pos = global_position

func _physics_process(delta: float) -> void:
	if can_move:
		# Add the gravity.
		if not is_on_floor():
			velocity += get_gravity() * delta

		# Handle jump.
		if Input.is_action_just_pressed("ui_accept") and is_on_floor():
			velocity.y = JUMP_VELOCITY
			

		# Get the input direction and handle the movement/deceleration.
		# As good practice, you should replace UI actions with custom gameplay actions.
		var direction := Input.get_axis("left", "right")
		if direction:
			velocity.x = direction * SPEED
		else:
			velocity.x = move_toward(velocity.x, 0, SPEED)

		move_and_slide()
		
		
		if self.global_position.y > 700:
			if spawn_pos != null:
				self.global_position = spawn_pos
				
				
		if velocity.length() > 10.0 and velocity.y == 0:
			player_sprite.play("walk")
		else:
			player_sprite.play("idle")
		
		if velocity.x != 0:
			player_sprite.play("walk")
			player_sprite.flip_h = velocity.x < 0
		elif velocity.y != 0:
			player_sprite.play("jump")




func _on_check_block_above_area_body_entered(body: Node2D) -> void:
	if not body.is_in_group("player"):
		wait_timer.start()
		

func _on_check_block_above_area_body_exited(body: Node2D) -> void:
	if not body.is_in_group("player"):
		wait_timer.stop()


func _on_wait_timer_timeout() -> void:
	self.global_position = spawn_pos
	velocity = Vector2.ZERO
	
