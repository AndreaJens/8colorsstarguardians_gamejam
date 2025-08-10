class_name TurnList extends Node2D

@export var turnPortraits : Array[TextureRect] = []
@export var turnLabels : Array[Label] = []
@export var labelOffset : int = 36
@export var maxTurnsToShow : int = 8
var turnArray : Array[int] = []
#var turnCharacterIndex : int = -1

# Called when the node enters the scene tree for the first time.
func _ready():
	for child in get_children():
		if child is Label:
			turnLabels.push_back(child)
		elif child is TextureRect:
			turnPortraits.push_back(child)
	for index in range(0, turnLabels.size()):
		turnLabels[index].set_position(Vector2(0, index * labelOffset))
		turnPortraits[index].set_position(Vector2(64, index * labelOffset))
		if index >= maxTurnsToShow:
			turnLabels[index].visible = false
			turnPortraits[index].visible = false

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	pass

func  setTurnCharacterIndex(turnCharacterIndex : int):
	var arySize = min(turnLabels.size(), min(turnArray.size(), maxTurnsToShow))
	for index in range(0, arySize):
		if turnArray[index] == turnCharacterIndex:
			turnLabels[index].set_position(Vector2(-32, index * labelOffset))
			turnPortraits[index].set_position(Vector2(32, index * labelOffset))
		else:
			turnLabels[index].set_position(Vector2(0, index * labelOffset))
			turnPortraits[index].set_position(Vector2(64, index * labelOffset))

func setNewTurnOrder(currentTurn : int, ticksPerTurn : int, 
					battlers : Array[CharacterBase], activeBattleTicks : Array[int]):
	for index in range(0, turnLabels.size()):
		turnLabels[index].text = str(currentTurn + index + 1)
	var turnTicks = activeBattleTicks.duplicate()
	turnArray.clear()
	var maxTurns = turnLabels.size()
	var entries = 0
	while entries < maxTurns:
		for index in range(0, battlers.size()):
				if !battlers[index].isKO():
					turnTicks[index] += battlers[index].getSpd()
					if turnTicks[index] >= ticksPerTurn:
						turnArray.push_back(index)
						entries += 1
						turnTicks[index] -= ticksPerTurn
	for index in range(0, turnPortraits.size()):
		turnPortraits[index].texture = battlers[turnArray[index]].turnListIcon
	
		#turnPortraits[index].set_position(Vector2(0, index * labelOffset))
