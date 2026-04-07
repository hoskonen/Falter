extends Node2D

@export var start_cell: Vector2i = Vector2i(2, 2)


func _ready() -> void:
	position = GridSystem.cell_to_world_center(start_cell)
