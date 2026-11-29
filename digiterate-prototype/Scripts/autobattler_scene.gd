# AutoBattlerScene.gd
extends Node

enum Phase { PREP, COMBAT }

var current_phase: Phase = Phase.PREP

@onready var enemy_board = $EnemyBoard
@onready var player_board = $PlayerBoard
@onready var prep_ui = $UIRoot/PrepUI
@onready var combat_ui = $UIRoot/CombatUI
@onready var round_manager = $RoundManager
@onready var quickhack_manager = $QuickhackManager

func _ready() -> void:
	start_prep_phase()

func start_prep_phase() -> void:
	current_phase = Phase.PREP
	prep_ui.visible = true
	combat_ui.visible = false
	round_manager.start_new_round()
	enemy_board.setup_enemy_units(round_manager.get_enemy_layout_for_round())
	player_board.clear_player_units()
	# Show deck, memory, etc.
	#prep_ui.init_for_round(round_manager.current_round) TODO implement this

func start_combat_phase() -> void:
	current_phase = Phase.COMBAT
	prep_ui.visible = false
	combat_ui.visible = true
	player_board.lock_placement()
	enemy_board.lock_placement()
	round_manager.begin_combat(player_board.get_units(), enemy_board.get_units())

func _process(delta: float) -> void:
	if current_phase == Phase.COMBAT:
		round_manager.update_combat(delta)
