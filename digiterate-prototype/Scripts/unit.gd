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
	queue_redraw()

	add_to_group("enemy_units" if is_enemy else "player_units")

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
	var group_name = "player_units" if is_enemy else "enemy_units"
	var candidates = get_tree().get_nodes_in_group(group_name)

	if candidates.is_empty():
		return null

	# Simple targeting: nearest unit
	var closest: Unit = null
	var closest_dist := INF

	for c in candidates:
		var d = global_position.distance_to(c.position)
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
	remove_from_group("enemy_units" if is_enemy else "player_units")
	queue_free()

func _draw() -> void:
	# TODO - make this actually draw units / meshes like we want.  These are placeholder circles.
	var unit_color = Color.DODGER_BLUE if is_enemy else Color.LIME_GREEN

	# Draw the unit body
	draw_circle(Vector2.ZERO, 20.0, unit_color)

	# Draw a white outline
	draw_arc(Vector2.ZERO, 20.0, 0.0, TAU, 32, Color.WHITE, 2.0)
