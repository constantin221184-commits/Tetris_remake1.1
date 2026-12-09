extends CharacterBody2D


const SPEED = 300.0
const JUMP_VELOCITY = -400.0

@onready var check_block_above_area: Area2D = $Check_block_above_area

var head_clear: bool = true

func _physics_process(delta: float) -> void:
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
		print("too low")




func _on_check_block_above_area_body_entered(body: Node2D) -> void:
	if not body.is_in_group("player"):
		head_clear = false
		print(head_clear)

func _on_check_block_above_area_body_exited(body: Node2D) -> void:
	if not body.is_in_group("player"):
		head_clear = true
		print(head_clear)
