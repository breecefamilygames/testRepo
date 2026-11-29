extends Node2D
class_name PlayerBoard

var units: Array[Unit] = []
var player_state: PlayerState

func _ready() -> void:
	# Optional: assign via autoload or scene reference
	player_state = get_node("/root/PlayerState")

func place_unit(unit_data: UnitData, position: Vector2) -> void:
	if not player_state.can_play_unit(unit_data):
		return

	var unit_scene: PackedScene = preload("res://Unit.tscn")
	var unit: Unit = unit_scene.instantiate()

	unit.init_from_data(unit_data, false)
	unit.position = position

	add_child(unit)  # <-- Unit becomes a child of PlayerBoard
	units.append(unit)

	player_state.play_unit(unit_data)

func get_units() -> Array[Unit]:
	var valid_units: Array[Unit] = []
	valid_units.assign(units.filter(func(u): return is_instance_valid(u)))
	return valid_units

func clear_player_units() -> void:
	for u in units:
		if is_instance_valid(u):
			u.queue_free()
	units.clear()

func lock_placement() -> void:
	set_process_input(false)
