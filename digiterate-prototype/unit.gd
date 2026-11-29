extends Node2D
class_name Unit

var max_hp: int
var hp: int
var attack: int
var speed: float
var is_enemy: bool

var attack_timer: float = 0.0
var attack_interval: float = 1.0
var target: Unit = null

func init_from_data(data: UnitData, enemy_side: bool) -> void:
	max_hp = data.max_hp
	hp = data.max_hp
	attack = data.attack
	speed = data.speed
	is_enemy = enemy_side

	add_to_group(is_enemy ? "enemy_units" : "player_units")

func _process(delta: float) -> void:
	if hp <= 0:
		die()
		return

	if target == null or not is_instance_valid(target) or target.hp <= 0:
		target = find_target()

	if target:
		attack_timer += delta
		if attack_timer >= attack_interval:
			perform_attack()
			attack_timer = 0.0

func find_target() -> Unit:
	var group_name = is_enemy ? "player_units" : "enemy_units"
	var candidates = get_tree().get_nodes_in_group(group_name)

	if candidates.is_empty():
		return null

	# Simple targeting: nearest unit
	var closest: Unit = null
	var closest_dist := INF

	for c in candidates:
		var d = position.distance_to(c.position)
		if d < closest_dist:
			closest_dist = d
			closest = c

	return closest

func perform_attack() -> void:
	if target and is_instance_valid(target):
		target.take_damage(attack)

func take_damage(amount: int) -> void:
	hp -= amount
	if hp <= 0:
		die()

func die() -> void:
	remove_from_group(is_enemy ? "enemy_units" : "player_units")
	queue_free()
