extends Node2D
class_name EnemyBoard

var units: Array[Unit] = []

func spawn_enemy(unit_data: UnitData, position: Vector2) -> void:
	var unit_scene: PackedScene = preload("res://Unit.tscn")
	var unit: Unit = unit_scene.instantiate()

	unit.init_from_data(unit_data, true)
	unit.position = position

	add_child(unit)  # <-- Unit becomes a child of EnemyBoard
	units.append(unit)

func setup_enemy_units(layout: Array) -> void:
	clear_enemy_units()

	for entry in layout:
		# entry should be { data: UnitData, pos: Vector2 }
		spawn_enemy(entry["data"], entry["position"])

func get_units() -> Array[Unit]:
	return units.filter(func(u): return is_instance_valid(u))

func clear_enemy_units() -> void:
	for u in units:
		if is_instance_valid(u):
			u.queue_free()
	units.clear()

func lock_placement() -> void:
	set_process_input(false)
