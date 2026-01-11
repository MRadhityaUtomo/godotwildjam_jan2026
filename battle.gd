extends Node2D

@export var player: Player
@export var enemy: Enemy

var player_bar := 0.0
var enemy_bar := 0.0

var bar_max := 100.0
var paused := false

# UI References
@onready var player_hp_label = $"../UI/PlayerStats/PlayerHP"
@onready var player_atk_label = $"../UI/PlayerStats/PlayerATK"
@onready var player_def_label = $"../UI/PlayerStats/PlayerDEF"
@onready var player_spd_label = $"../UI/PlayerStats/PlayerSPD"
@onready var player_bar_ui = $"../UI/PlayerStats/PlayerBar"

@onready var enemy_hp_label = $"../UI/EnemyStats/EnemyHP"
@onready var enemy_atk_label = $"../UI/EnemyStats/EnemyATK"
@onready var enemy_def_label = $"../UI/EnemyStats/EnemyDEF"
@onready var enemy_spd_label = $"../UI/EnemyStats/EnemySPD"
@onready var enemy_bar_ui = $"../UI/EnemyStats/EnemyBar"

func _process(delta):
	if paused:
		return
	
	if player.hp <= 0 or enemy.hp <= 0:
		return
	
	player_bar += player.spd * delta
	enemy_bar += enemy.spd * delta

	if player_bar >= bar_max:
		player_turn()
		player_bar = 0

	if enemy_bar >= bar_max:
		enemy_turn()
		enemy_bar = 0
	
	update_ui()

func update_ui():
	# Update player stats
	player_hp_label.text = "HP: %d/%d" % [player.hp, player.max_hp]
	player_atk_label.text = "ATK: %d" % player.atk
	player_def_label.text = "DEF: %d" % player.def
	player_spd_label.text = "SPD: %d" % player.spd
	player_bar_ui.value = player_bar
	
	# Update enemy stats
	enemy_hp_label.text = "HP: %d/%d" % [enemy.hp, enemy.max_hp]
	enemy_atk_label.text = "ATK: %d" % enemy.atk
	enemy_def_label.text = "DEF: %d" % enemy.def
	enemy_spd_label.text = "SPD: %d" % enemy.spd
	enemy_bar_ui.value = enemy_bar

func player_turn():
	print("Player attacks")
	player.attack(enemy)

func enemy_turn():
	print("Enemy attacks")
	enemy.attack(player)
