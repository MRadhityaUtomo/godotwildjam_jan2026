extends Node2D

class_name Player

# Base stats (never modified)
var base_max_hp = 100
var base_atk = 10
var base_def = 5
var base_spd = 100

# Current stats (affected by parts)
var max_hp = 100
var atk = 10
var def = 5
var spd = 100

var hp = 100


func take_damage(amount):
	var final_damage = max(amount - def, 1)
	hp -= final_damage
	
	if hp <= 0:
		die()

func attack(target):
	target.take_damage(atk)

func die():
	print("Player died")

func reset_stats():
	max_hp = base_max_hp
	atk = base_atk
	def = base_def
	spd = base_spd
