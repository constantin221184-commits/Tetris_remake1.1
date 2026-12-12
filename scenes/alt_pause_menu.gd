extends Control

@onready var v_box_container: VBoxContainer = $PanelContainer/VBoxContainer/ButtonContainer
var current_row: int = 0

@onready var left_arrow: TextureRect = $LeftArrow
@onready var right_arrow: TextureRect = $RightArrow
@onready var board_layer: TileMapLayer = $"../../Block_spawn/Board_layer"

@export var arrow_padding: float = 16.0
@onready var block_spawn: Node2D = $"../../Block_spawn"



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	await get_tree().process_frame
	update_arrows()
	visible = false
	
	load_tilemap()

func _unhandled_input(event: InputEvent) -> void:
	var row_count = v_box_container.get_child_count()
	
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
			get_tree().change_scene_to_file("res://scenes/costum_level_editor.tscn")
			load_tilemap()
			accept_event()
			
		elif current_row == 2 and block_spawn.process_mode != PROCESS_MODE_DISABLED:
			get_tree().paused = false
			AudioServer.set_bus_effect_enabled(0, 0, false)
			get_tree().change_scene_to_file("res://scenes/main_menu.tscn")
			accept_event()
			
		elif current_row == 2 and block_spawn.process_mode != PROCESS_MODE_INHERIT:
			save_scene()
			get_tree().paused = false
			AudioServer.set_bus_effect_enabled(0, 0, false)
			get_tree().change_scene_to_file("res://scenes/main_menu.tscn")
			accept_event()

		print(current_row)

const SAVE_PATH := "user://tilemap_save.json"
func save_scene() -> void:
	var data := {
		"tilemap": board_layer.get_tile_map_data_as_array().hex_encode(),
	}
	var file := FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	file.store_string(JSON.stringify(data, "\t"))
	file.close()

func load_tilemap() -> void:
	if not FileAccess.file_exists(SAVE_PATH):
		return
	var file := FileAccess.open(SAVE_PATH, FileAccess.READ)
	var data: Dictionary = JSON.parse_string(file.get_as_text())
	file.close()

	var tile_bytes: PackedByteArray = data.get("tilemap", "").hex_decode()
	board_layer.set_tile_map_data_from_array(tile_bytes)   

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
	

	
