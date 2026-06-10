extends Node2D

var score = [0, 0]
var side = 0

@onready var PLAYERA = $player
@onready var PLAYERB = $botb


# Called when the node enters the scene tree for the first time.
func _ready():
	$"ball".born(get_side())
	process_mode = Node.PROCESS_MODE_PAUSABLE

	
func get_side():
	if side:
		side = 0
		return 1
	else:
		side = 1
		return 0

func points(team):
	if team in [0, 1]:
		score[team] += 1
	$"scorea".text = str(score[0])
	$"scoreb".text = str(score[1])
	
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass
