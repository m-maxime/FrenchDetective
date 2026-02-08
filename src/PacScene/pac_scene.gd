extends Node2D
class_name PacScene

@export var far_distance: float = 200.0
@export var near_distance: float = 800.0

@export var player: PacPlayer
@onready var nav_region: NavigationRegion2D = $NavigationRegion2D

func _input(event:InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			player.set_movement_target(event.position)
