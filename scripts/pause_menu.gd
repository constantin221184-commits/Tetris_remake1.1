extends Control

@onready var v_box_container: VBoxContainer = $PanelContainer/VBoxContainer/ButtonContainer
var current_row: int = 0

@onready var left_arrow: TextureRect = $LeftArrow
@onready var right_arrow: TextureRect = $RightArrow

@export var arrow_padding: float = 16.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	await get_tree().process_frame
	update_arrows()
	visible = false

func _unhandled_input(event: InputEvent) -> void:
	var row_count = v_box_container.get_child_count()
	
	if get_tree().paused == true:
		if event.is_action_pressed("DOWN"):
			current_row = (current_row + 1) % row_count
			await get_tree().process_frame
			update_arrows()
			accept_event()
			
		elif event.is_action_pressed("UP"):
			current_row = (current_row -1 + row_count) % row_count
			await get_tree().process_frame
			update_arrows()
			accept_event()
			
		elif event.is_action_pressed("ENTER"):
			if current_row == 0:
				get_tree().paused = false
				AudioServer.set_bus_effect_enabled(0, 0, false)
				resume()
				accept_event()
				
			elif current_row == 1:
				get_tree().paused = false
				AudioServer.set_bus_effect_enabled(0, 0, false)
				get_tree().reload_current_scene()
				resume()
				accept_event()
				
			elif current_row == 2:
				get_tree().paused = false
				AudioServer.set_bus_effect_enabled(0, 0, false)
				get_tree().change_scene_to_file("res://scenes/main_menu.tscn")
				accept_event()
			
			print(current_row)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	testEsc()

func resume() -> void:
	visible = false
	$AnimationPlayer.play_backwards("blur")
	AudioServer.set_bus_effect_enabled(0, 0, false)
	

func pause() -> void:
	visible = true
	get_tree().paused = true
	$AnimationPlayer.play("blur")
	AudioServer.set_bus_effect_enabled(0, 0, true)

func testEsc() -> void:
	if Input.is_action_just_pressed("ESC"):
		if get_tree().paused == false:
			pause()
		else:
			get_tree().paused = false
			resume()
			


func update_arrows() -> void:
	var target_row := v_box_container.get_child(current_row) as Control
	if target_row == null:
		return
		
	var rect := target_row.get_global_rect()
	var center_y := rect.position.y + rect.size.y * 0.5
	
	left_arrow.global_position = Vector2(
		rect.position.x - left_arrow.size.x - arrow_padding,
		center_y - left_arrow.size.y * 0.5
	)
	
	right_arrow.global_position = Vector2(
		rect.end.x + right_arrow.size.x + arrow_padding,
		center_y - right_arrow.size.y * 0.5
		
	)
	

	
