extends Node2D

var i_tetromino: Array = [
	[Vector2i(0, 1), Vector2i(1, 1), Vector2i(2, 1), Vector2i(3, 1)], # 0 degrees
	[Vector2i(2, 0), Vector2i(2, 1), Vector2i(2, 2), Vector2i(2, 3)], # 90 degrees
	[Vector2i(0, 2), Vector2i(1, 2), Vector2i(2, 2), Vector2i(3, 2)], # 180 degrees
	[Vector2i(1, 0), Vector2i(1, 1), Vector2i(1, 2), Vector2i(1, 3)]  # 270 degrees
]
 
var t_tetromino: Array = [
	[Vector2i(1, 0), Vector2i(0, 1), Vector2i(1, 1), Vector2i(2, 1)], # 0 degrees
	[Vector2i(1, 0), Vector2i(1, 1), Vector2i(2, 1), Vector2i(1, 2)], # 90 degrees
	[Vector2i(0, 1), Vector2i(1, 1), Vector2i(2, 1), Vector2i(1, 2)], # 180 degrees
	[Vector2i(1, 0), Vector2i(0, 1), Vector2i(1, 1), Vector2i(1, 2)]  # 270 degrees
]
 
var o_tetromino: Array = [
	[Vector2i(0, 0), Vector2i(1, 0), Vector2i(0, 1), Vector2i(1, 1)], # All rotations are the same
	[Vector2i(0, 0), Vector2i(1, 0), Vector2i(0, 1), Vector2i(1, 1)], # All rotations are the same
	[Vector2i(0, 0), Vector2i(1, 0), Vector2i(0, 1), Vector2i(1, 1)], # All rotations are the same
	[Vector2i(0, 0), Vector2i(1, 0), Vector2i(0, 1), Vector2i(1, 1)]  # All rotations are the same
]
 
var z_tetromino: Array = [
	[Vector2i(0, 0), Vector2i(1, 0), Vector2i(1, 1), Vector2i(2, 1)], # 0 degrees
	[Vector2i(2, 0), Vector2i(1, 1), Vector2i(2, 1), Vector2i(1, 2)], # 90 degrees
	[Vector2i(0, 1), Vector2i(1, 1), Vector2i(1, 2), Vector2i(2, 2)], # 180 degrees
	[Vector2i(1, 0), Vector2i(0, 1), Vector2i(1, 1), Vector2i(0, 2)]  # 270 degrees
]
 
var s_tetromino: Array = [
	[Vector2i(1, 0), Vector2i(2, 0), Vector2i(0, 1), Vector2i(1, 1)], # 0 degrees
	[Vector2i(1, 0), Vector2i(1, 1), Vector2i(2, 1), Vector2i(2, 2)], # 90 degrees
	[Vector2i(1, 1), Vector2i(2, 1), Vector2i(0, 2), Vector2i(1, 2)], # 180 degrees
	[Vector2i(0, 0), Vector2i(0, 1), Vector2i(1, 1), Vector2i(1, 2)]  # 270 degrees
]
 
var l_tetromino: Array = [
	[Vector2i(2, 0), Vector2i(0, 1), Vector2i(1, 1), Vector2i(2, 1)], # 0 degrees
	[Vector2i(1, 0), Vector2i(1, 1), Vector2i(1, 2), Vector2i(2, 2)], # 90 degrees
	[Vector2i(0, 1), Vector2i(1, 1), Vector2i(2, 1), Vector2i(0, 2)], # 180 degrees
	[Vector2i(0, 0), Vector2i(1, 0), Vector2i(1, 1), Vector2i(1, 2)]  # 270 degrees
]
 
var j_tetromino: Array = [
	[Vector2i(0, 0), Vector2i(0, 1), Vector2i(1, 1), Vector2i(2, 1)], # 0 degrees
	[Vector2i(1, 0), Vector2i(2, 0), Vector2i(1, 1), Vector2i(1, 2)], # 90 degrees
	[Vector2i(0, 1), Vector2i(1, 1), Vector2i(2, 1), Vector2i(2, 2)], # 180 degrees
	[Vector2i(1, 0), Vector2i(1, 1), Vector2i(0, 2), Vector2i(1, 2)]  # 270 degrees
]

var tetrominos: Array = [i_tetromino, t_tetromino, o_tetromino, z_tetromino, s_tetromino, l_tetromino, j_tetromino]
var all_tetrominos: Array = tetrominos.duplicate()

@export var COLS: int = 200
@export var ROWS: int = 21

@export var START_POSITION: Vector2i = Vector2i(10, 1)
var current_position: Vector2i

var movement_directions: Array[Vector2i] = [Vector2i.LEFT, Vector2i.DOWN, Vector2i.RIGHT]



var current_tetromino_type: Array
var next_tetromino_type: Array
var rotation_index: int = 0
var active_tetromino: Array = []

var tile_id: int = 0
var piece_atlas: Vector2i
var next_piece_atlas: Vector2i

@onready var board_layer: TileMapLayer = $Board_layer
@onready var active_layer: TileMapLayer = $Active_layer


@export var preview_tetromino_position : Vector2i = Vector2i(31, 6) 



@onready var speed_text: Label
var score : int = 0


var is_holding_left = false
var is_holding_right = false
var hold_start_time := 0.0
var hold_threshold := .3
var repeat_interval := 0.15
var repeat_timer := 0.0
var spawn_pos: Vector2
var is_game_running : bool = false


@export_category("Block Movement")
var fall_timer: float = 0
@export var fall_interval: float = 1.0
@export var fast_fall_multiplier: float = 10.0

@export_category("Fun Stuff")


@onready var player: CharacterBody2D = $Player
@onready var timer: Control = $Timer

var can_play = false
var original_player_pos
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	original_player_pos = player.position
	Events.player_hit.connect(die)
	
	speed_text = GameHud.get_node("FallSpeedLabel")
	GameHud.visible = true

	start_new_game()
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:

	if is_game_running and can_play:
		var move_direction = Vector2i.ZERO
		
		destroy_blocks_below()
		
		if Input.is_action_just_pressed("ui_left"):
			move_direction = Vector2i.LEFT
			is_holding_left = true
			hold_start_time = Time.get_ticks_msec() / 1000.0
			repeat_timer = 0.0
			
			
		elif Input.is_action_just_pressed("ui_right"):
			move_direction = Vector2i.RIGHT
			is_holding_right = true
			hold_start_time = Time.get_ticks_msec() / 1000.0
			repeat_timer = 0.0
			
		if is_holding_left and Input.is_action_pressed("ui_left"):
			if Time.get_ticks_msec() / 1000.0 - hold_start_time >= hold_threshold:
				repeat_timer += delta * GameHud.score_multiply
				if repeat_timer >= repeat_interval:
					move_direction = Vector2i.LEFT
					repeat_timer = 0.0
			
				
		if is_holding_right and Input.is_action_pressed("ui_right"):
			if Time.get_ticks_msec() / 1000.0 - hold_start_time >= hold_threshold:
				repeat_timer += delta
				if repeat_timer >= repeat_interval:
					move_direction = Vector2i.RIGHT
					repeat_timer = 0.0
					
			
				
			if Input.is_action_just_released("ui_left"):
				is_holding_left = false
				
			if Input.is_action_just_released("ui_right"):
				is_holding_right = false
				
		if not Input.is_action_pressed("ui_left") or Input.is_action_just_released("ui_left"):
			is_holding_left = false
		if not Input.is_action_pressed("ui_right") or Input.is_action_just_released("ui_right"):
			is_holding_right = false
		
		if move_direction != Vector2i.ZERO:
			move_tetromino(move_direction)
		
		if Input.is_action_just_pressed("ui_up"):
			rotate_tetromino()
			
		var current_fall_interval = fall_interval
		if Input.is_action_pressed("ui_down"):
			current_fall_interval /= fast_fall_multiplier
			
		fall_timer += delta
		if fall_timer >= current_fall_interval:
			move_tetromino(Vector2i.DOWN)
			fall_timer = 0
			
			
		# bomb mechanic
		
		#if Input.is_action_just_pressed("bomb"):
			#trigger_bomb_mechanic()
			
			# debug mode
		if Input.is_action_just_pressed("teleport"):
			player.global_position = get_global_mouse_position()
			print(player.global_position)
			#
	
		

func _unhandled_input(_event: InputEvent) -> void:
	if $"/root/GameHud/GameOverLabel".visible == true:
		if Input.is_action_just_pressed("ENTER"):
			restart_level()
			Sfx.restart_sound.pitch_scale = randf_range(0.8, 1.2)
			Sfx.restart_sound.play()

func start_new_game() -> void:
	if can_play:
		spawn_pos = player.global_position
		is_game_running = true	
		
		clear_next_tetromino_preview()
		
		
		GameHud.visible = true
		
		$"/root/GameHud/GameOverLabel".visible = false
		
		fall_interval = fall_interval / GameHud.score_multiply
		
		if speed_text != null:
			speed_text.text = "SPEED 
			
			" + str(round(1 / fall_interval * 10) )
		

	
	is_holding_left = false
	is_holding_right = false
	current_tetromino_type = choose_tetromino()
	piece_atlas = Vector2i(all_tetrominos.find(current_tetromino_type), 0)
	next_tetromino_type = choose_tetromino()
	next_piece_atlas = Vector2i(all_tetrominos.find(next_tetromino_type), 0)
	initialize_tetromino()
	
	
func choose_tetromino() -> Array:
	var selected_tetromino: Array
	
	if tetrominos.is_empty():
		tetrominos = all_tetrominos.duplicate()
	
	tetrominos.shuffle()
	selected_tetromino = tetrominos.pop_front()
	
	#if not tetrominos.is_empty():
		#tetrominos.shuffle()
		#selected_tetromino = tetrominos.pop_front()
	#else:
		#tetrominos = all_tetrominos.duplicate()
		#tetrominos.shuffle()
		#selected_tetromino = tetrominos.pop_front()
		
	return selected_tetromino
	
func initialize_tetromino() -> void:
	current_position = START_POSITION
	active_tetromino = current_tetromino_type[rotation_index]
	render_tetromino(active_tetromino, current_position, piece_atlas)
	render_tetromino(next_tetromino_type[0], preview_tetromino_position, next_piece_atlas)
	
func render_tetromino(tetromino: Array, position: Vector2i, atlas: Vector2i) -> void:
	for block in tetromino:
		active_layer.set_cell(position + block, tile_id, atlas)
		
func clear_tetromino() -> void:
	for block in active_tetromino:
		active_layer.erase_cell(current_position + block)
	
func rotate_tetromino() -> void:
	if is_valid_rotation():
		clear_tetromino()
		rotation_index = (rotation_index -1) % 4
		active_tetromino = current_tetromino_type[rotation_index]
		render_tetromino(active_tetromino, current_position, piece_atlas)
		Sfx.rotate_block_sound.pitch_scale = randf_range(0.8, 1.2)
		Sfx.rotate_block_sound.play()
	
	
func move_tetromino(direction: Vector2i) -> void:
	if is_valid_move(direction):
		clear_tetromino()
		current_position += direction
		render_tetromino(active_tetromino, current_position, piece_atlas)
	else:
		if direction == Vector2i.DOWN:
			land_tetromino()
			check_rows()
			current_tetromino_type = next_tetromino_type
			piece_atlas = next_piece_atlas
			next_tetromino_type= choose_tetromino()
			next_piece_atlas = Vector2i(all_tetrominos.find(next_tetromino_type), 0)
			clear_next_tetromino_preview()
			initialize_tetromino()
			is_game_over()
		
func land_tetromino() -> void:
	for i in active_tetromino:
		active_layer.erase_cell(current_position + i)
		board_layer.set_cell(current_position + i, tile_id, piece_atlas)
		
		Sfx.tetromino_land_sound.play()
		
func clear_next_tetromino_preview() -> void:
	for i in range(-200, 200):  				 # nicht im originalen
		for j in range(-200, 200):
			active_layer.erase_cell(Vector2i(i, j))
			
func check_rows() -> void:
	var row: int = ROWS
	while row > 0:
		var cells_filled: int = 0
		for i in range(COLS):
			if not is_within_bounds(Vector2i(i + 1, row)):
				cells_filled += 1
		if cells_filled == COLS:
			shift_rows(row)
		else:
			row -= 1
			
			
	
func shift_rows(row) -> void:
	var atlas: Vector2i
	for i in range(row, 1, -1):
		for j in range(COLS):
			atlas = board_layer.get_cell_atlas_coords(Vector2i(j + 1, i -1 ))
			if atlas == Vector2i(-1 , -1):
				board_layer.erase_cell(Vector2i(j + 1, i))
				#score += 1 
				#update_score_text()
			else:
				board_layer.set_cell(Vector2i(j +1, i), tile_id, atlas)
				

func clear_board() -> void:
	for i in range(ROWS):
		for j in range(COLS):
			board_layer.erase_cell(Vector2i(j + 1, i + 1))

func is_valid_move(new_position: Vector2i) -> bool:
	for block in active_tetromino:
		if not is_within_bounds(current_position + block + new_position):
			return false
	return true
	
func is_valid_rotation() -> bool:
	var next_rotation = (rotation_index + 1) % 4
	var rotated_tetromino = current_tetromino_type[next_rotation]
	
	for block in rotated_tetromino:
		if not is_within_bounds(current_position + block):
			return false
	return true
	
func is_within_bounds(pos: Vector2i) -> bool:
	#if pos.x < 0 or pos.x >= COLS + 1 or pos.y < 0 or pos.y >= ROWS + 1:
		#return false
	pass
	
	var tile_id = board_layer.get_cell_source_id(pos)
	return tile_id == -1

func is_game_over() -> void:
	for i in active_tetromino:
		if not is_within_bounds(i + current_position):
			land_tetromino()
			$"/root/GameHud/GameOverLabel".visible = true
			is_game_running = false
			player.can_move = false
			
			Sfx.death_sound.pitch_scale = randf_range(0.8, 1.2)
			Sfx.death_sound.play()
			
			if timer != null:
				timer.stop_timer()
			
			
func die() -> void:
	#land_tetromino()
	$"/root/GameHud/GameOverLabel".visible = true
	is_game_running = false
	player.can_move = false
	Sfx.death_sound.pitch_scale = randf_range(0.8, 1.2)
	Sfx.death_sound.play()

#func trigger_bomb_mechanic() -> void:
	#
	#if player != null and board_layer != null:
		#var player_location = board_layer.local_to_map(board_layer.to_local(player.global_position))
		#var local_pos := board_layer.to_local(player.global_position)
		#var center_tetromino := board_layer.local_to_map(local_pos) 
		#
		#for dx in range(-bomb_radius, bomb_radius + 1):
			#for dy in range(-bomb_radius, bomb_radius + 1):
				#var target_tetromino := center_tetromino + Vector2i(dx, dy)
				#if board_layer.get_cell_source_id(target_tetromino) != -1:
					#board_layer.erase_cell(target_tetromino)
					#
		#var explosion := explosion_scene.instantiate()
		#explosion.global_position = player.global_position
		#get_tree().current_scene.add_child(explosion)
		##sounds
		#
		
#func ghost_tetromino() -> void:
	#var ghost_position 
	#var test_pos 
	
func destroy_blocks_below() -> void:
	if current_position.y > ROWS:
		clear_tetromino()
		initialize_tetromino()
		print("ur below")

func teleport_player_to_spawn() -> void:
	player.global_position = spawn_pos
	
func restart_level() -> void:
	player.position = original_player_pos
	$"/root/GameHud/GameOverLabel".visible = false
	
