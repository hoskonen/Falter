extends Node2D

# --- Config ---
@export var start_cell: Vector2i = Vector2i(1, 1)

# --- State ---
@onready var visual_root: Node2D = $VisualRoot
var current_cell: Vector2i
var is_moving: bool = false


func _ready() -> void:
	current_cell = start_cell
	position = GridSystem.cell_to_world_center(current_cell)
	print("Player ready at: ", position)


func _unhandled_input(event: InputEvent) -> void:
	if is_moving:
		return

	if event.is_action_pressed("move_right"):
		try_move(Vector2i.RIGHT)
	elif event.is_action_pressed("move_left"):
		try_move(Vector2i.LEFT)
	elif event.is_action_pressed("move_up"):
		try_move(Vector2i.UP)
	elif event.is_action_pressed("move_down"):
		try_move(Vector2i.DOWN)


func try_move(dir: Vector2i) -> void:
	var target := current_cell + dir

	# later: ask world if blocked
	move_to_cell(target)


func move_to_cell(target_cell: Vector2i) -> void:
	is_moving = true

	var end_pos := GridSystem.cell_to_world_center(target_cell)

	current_cell = target_cell

	var tween := create_tween()

	# move
	tween.tween_property(self, "position", end_pos, 0.18)

	# simple squash/stretch (your “drag feel” start)
	tween.parallel().tween_property(visual_root, "scale", Vector2(1.1, 0.9), 0.08)
	tween.chain().tween_property(visual_root, "scale", Vector2.ONE, 0.1)

	await tween.finished
	is_moving = false
