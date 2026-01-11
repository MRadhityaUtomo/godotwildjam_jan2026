extends Node2D

class_name Enemy

# Base stats
var base_max_hp = 100
var base_atk = 8
var base_def = 3
var base_spd = 80

# Current stats
var max_hp = 50
var atk = 8
var def = 3
var spd = 80

var hp = 50


func take_damage(amount):
	var final_damage = max(amount - def, 1)
	hp -= final_damage
	
	if hp <= 0:
		die()

func attack(target):
	target.take_damage(atk)

func die():
	print("Enemy died")
