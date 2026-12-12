extends VBoxContainer

var menu_rows : int
var difficulties: Array = ["EASY (0.7x)", "NORMAL (1.5x)", "HARD (2.5x)", "CRANKED TO 11 (3.5x)"]
@export var available_levels: Array[PackedScene]
@export var levels: Array[int] = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
var difficulty_index: int = 0
var current_row: int = 0

@onready var left_arrow: TextureRect = $"../LeftArrow"

@onready var right_arrow: TextureRect = $"../RightArrow"


@onready var difficulty_label: Label = $Difficulty_container/Value_label

@onready var level_label: Label = $Level_container/Level_Value_label
@onready var multiply_label: Label

@onready var h_box_container: VBoxContainer = $"."

@export var arrow_padding: float = 16.0

@onready var best_time_value_label: Label = $Times_container/Best_time_Value_label


var level_index: int = 0

var multiply_value: float = .7

@onready var main_menu: Control = $".."


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	update_texts()
	await get_tree().process_frame
	update_arrows()
	
	multiply_label = GameHud.get_node("Multiply_label")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func _unhandled_input(event: InputEvent) -> void:
	var row_count = h_box_container.get_child_count()
	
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
	
	elif event.is_action_pressed("LEFT"):
		change_value(-1)
		accept_event()
	
	elif event.is_action_pressed("RIGHT"):
		change_value(1)
		accept_event()
		
	elif event.is_action_pressed("ENTER"):
		if current_row == 2:
			start_game()
			accept_event()
		if current_row == 4:
			get_tree().change_scene_to_file("res://scenes/costum_level_editor.tscn")
			accept_event()
	
	
func change_value(step: int) -> void:
	if current_row == 0:
		difficulty_index = clamp(difficulty_index + step, 0, difficulties.size() -1)
	elif current_row == 1:
		level_index = clamp(level_index + step, 0, levels.size() -1)
	
	update_texts()
	update_time()
	await get_tree().process_frame
	update_arrows()
	

func update_texts() -> void:
	if TimeInLevels.times_visible == true:
		$Times_container/time_label.visible = true
		$Times_container/Best_time_Value_label.visible = true
	else:
		$Times_container/time_label.visible = false
		$Times_container/Best_time_Value_label.visible = false
	
	difficulty_label.text = difficulties[difficulty_index]
	level_label.text = str(levels[level_index])
	
	
	if multiply_label != null:
		if difficulty_index > 0:
			multiply_label.text = "(x" + str(difficulty_index + .5) + ")"
			multiply_value = (difficulty_index + .5)
			Sfx.change_sound.play()
	
		else:
			multiply_label.text = "(x0.7)"
			multiply_value = 0.7
		
		
	
	

func update_arrows() -> void:
	var target_row := h_box_container.get_child(current_row) as Control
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
	
	
func start_game() -> void:
	
	if GameHud.score_multiply != null:
		GameHud.score_multiply = multiply_value
		main_menu.multi = multiply_value
		print(GameHud.score_multiply)
		
	if level_index >= 0 and level_index < available_levels.size() and available_levels[level_index] != null:
		get_tree().change_scene_to_packed(available_levels[level_index])
		Sfx.confirm_sound.play()
	
	
func update_time() -> void:
	var times_array : Array[String] = TimeInLevels.best_times
	
	if times_array[level_index] == "00:00:00" or times_array[level_index].is_empty():
		reset_label()
		
	var current_value = times_array[level_index]
	if level_index >= 0 and level_index < times_array.size():
		if current_value > "00:00:00":
			best_time_value_label.text = times_array[level_index]

func reset_label() -> void:
	best_time_value_label.text = "00:00:00"
	
	
	
