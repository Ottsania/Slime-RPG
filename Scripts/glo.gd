extends Node

var phase = "explore"

var in_combat: bool = false
var slime_count: int = 0
var worm_count: int = 0
var cactus_count: int = 0
var fire_count: int = 0

#var firebolt_chain: int = 0

var first_strike: bool = false

func _process(_delta: float) -> void:
	if slime_count == 0 && worm_count == 0 && cactus_count == 0 && fire_count == 0:
		in_combat = false
	else:
		in_combat = true
#signal slime_death
#signal slime_spotted_player
#signal wizard_turn
