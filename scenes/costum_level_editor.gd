extends Node2D

@onready var board_layer: TileMapLayer = $Block_spawn/Board_layer
const source : int = 0
const atlas_coords : Vector2i = Vector2i(7, 0)

@onready var camera_2d: Camera2D = $Camera2D
@onready var player: CharacterBody2D = $Block_spawn/Player
@onready var pause_menu: Control = $CanvasLayer/PauseMenu

@onready var block_spawn: Node2D = $Block_spawn

var can_edit_level = true

var cam_start_pos : Vector2
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pause_menu.load_tilemap()
	block_spawn.process_mode = Node.PROCESS_MODE_DISABLED
	block_spawn.clear_tetromino()
	block_spawn.clear_next_tetromino_preview()
	
	GameHud.visible = false
	player.can_move = false
	cam_start_pos = camera_2d.position
	$HUD.visible = true


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass



func _unhandled_input(event: InputEvent) -> void:
	if can_edit_level:
		#if not event is InputEventMouseButton or InputEventMouseMotion:
		#	return
		#
		place_blocks()
		erase_blocks()
		
		if event is InputEventMouseMotion and Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
			paint_blocks(MOUSE_BUTTON_LEFT)
		elif event is InputEventMouseMotion and Input.is_mouse_button_pressed(MOUSE_BUTTON_RIGHT):
			paint_blocks(MOUSE_BUTTON_RIGHT)
		
	if event is InputEventMouseMotion and Input.is_mouse_button_pressed(MOUSE_BUTTON_MIDDLE):
		camera_2d.position -= event.relative
	


	
func erase_blocks() -> void:
	var cell = board_layer.local_to_map(board_layer.to_local(get_global_mouse_position()))
	
	if Input.is_action_pressed("MB_right"):
		board_layer.erase_cell(cell)
		

func place_blocks() -> void:
	var cell = board_layer.local_to_map(board_layer.to_local(get_global_mouse_position()))
	
	if Input.is_action_pressed("MB_left"):
		board_layer.set_cell(cell, source, atlas_coords)
	
	

func paint_blocks(button: int) -> void:
	var cell = board_layer.local_to_map(board_layer.to_local(get_global_mouse_position()))
	
	if button == MOUSE_BUTTON_LEFT:
		board_layer.set_cell(cell, source, atlas_coords)
	elif button == MOUSE_BUTTON_RIGHT:
		board_layer.erase_cell(cell)
	
	


func _on_test_level_button_button_down() -> void:
	if Input.is_action_just_pressed("MB_left"):
		pause_menu.save_scene()
		can_edit_level = false
		player.can_move = true
		camera_2d.position = cam_start_pos
		GameHud.visible = true
		$HUD.visible = false
		block_spawn.process_mode = Node.PROCESS_MODE_ALWAYS
		block_spawn.start_new_game()
		pause_menu.save_scene()
