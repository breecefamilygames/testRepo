extends Node
class_name RoundManager


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

signal combat_ended(player_won: bool)

var current_round: int = 0
var active_player_units: Array[Unit] = []
var active_enemy_units: Array[Unit] = []
var is_combat_active: bool = false

func start_new_round() -> void:
	current_round += 1
	is_combat_active = false
	print("Starting Prep for Round ", current_round)
	# Reset combat tracking for the new round.
	active_player_units.clear()
	active_enemy_units.clear()

func get_enemy_layout_for_round() -> Array:
	# Placeholder: Returns an array of dictionaries (or custom SpawnData resources)
	# telling EnemyBoard which UnitData to spawn and where.
	var enemy_unit_data = preload("res://Resources/Units/test_enemy.tres") # Update this path!
	
	return [
		{ "data": enemy_unit_data, "position": Vector2(100, 100) },
		{ "data": enemy_unit_data, "position": Vector2(100, 200) }
	]

func begin_combat(player_units: Array[Unit], enemy_units: Array[Unit]) -> void:
	active_player_units = player_units
	active_enemy_units = enemy_units
	is_combat_active = true
	print("Combat started! Player units: ", player_units.size(), " vs Enemy units: ", enemy_units.size())

func update_combat(_delta: float) -> void:
	if not is_combat_active:
		return
		
	# Clean up defeated/freed units from our active tracking arrays
	active_player_units = active_player_units.filter(func(u): return is_instance_valid(u))
	active_enemy_units = active_enemy_units.filter(func(u): return is_instance_valid(u))
	
	# Check win/loss conditions
	if active_enemy_units.is_empty():
		_end_combat(true)
	elif active_player_units.is_empty():
		_end_combat(false)
	else:
		# TODO: Add movement, targeting, and attack ticks here
		pass

func _end_combat(player_won: bool) -> void:
	is_combat_active = false
	print("Combat ended! Player won: ", player_won)
	combat_ended.emit(player_won)
