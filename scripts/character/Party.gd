class_name Party extends Node2D

@export var members : Array[CharacterBase]
@export var screenPosition : Vector2 = Vector2(480,270)
@export var viewportSize : Vector2 = Vector2(256.0,540.0)
var customPositions : Array = []

var highlightedCharacterName : String = ""

signal characterChosenAsTarget(character : CharacterBase)

func size():
	return members.size()
	
func empty():
	return members.is_empty()
	
func hasMember(uniqueName : String):
	for member in members:
		if member.characterUniqueName == uniqueName:
			return true
	return false

func getAverageLifePercentage():
	var maxHpTotal = 0
	var currentHpTotal = 0
	for member in members:
		currentHpTotal += member.getHp()
		maxHpTotal += member.getMaxHp()
	return 100 * currentHpTotal / float(maxHpTotal)

func criticalAverageHp():
	return getAverageLifePercentage() <= 25
	
func setPosition(newScreenPosition):
	screenPosition = newScreenPosition
	transform.origin = newScreenPosition
	if !members.is_empty():
		if customPositions.is_empty():
			if members.size() == 1:
				members[0].setScreenPosition(Vector2(0,0))
			else:
				var actorPositionOffset = Vector2(viewportSize.x / (members.size() - 1), 0.)
				var actorPositionStart = Vector2(- viewportSize.x / 2, 0.0)
				var memberIndex = 0
				for member in members:
					var newPosition = actorPositionStart + memberIndex * actorPositionOffset
					member.setScreenPosition(newPosition)
					memberIndex += 1
		else:
			for index in range(0, customPositions.size()):
				members[index].setScreenPosition(customPositions[index])

func selectRandomTarget():
	if empty():
		return null
	var index : int = GlobalValues.rng.randi() % members.size()
	return members[index]
	
func selectRandomAliveTarget():
	if empty() or defeated():
		return null
	var tmpMembers : Array[CharacterBase] = []
	for member in members:
		if !member.isKO():
			tmpMembers.push_back(member)
	var index : int = GlobalValues.rng.randi() % tmpMembers.size()
	if tmpMembers.is_empty():
		return null
	return tmpMembers[index]
	
func selectRandomDeadTarget():
	if empty() or defeated():
		return null
	var tmpMembers : Array[CharacterBase] = []
	for member in members:
		if member.isKO():
			tmpMembers.push_back(member)
	if tmpMembers.is_empty():
		return null
	var index : int = GlobalValues.rng.randi() % tmpMembers.size()
	return tmpMembers[index]

func numberOfAliveMembers():
	var number = 0
	for member in members:
		if !member.isKO():
			number += 1
	return number
	
func numberOfDeadMembers():
	return members.size() - numberOfAliveMembers()

func defeated():
	for member in members:
		if !member.isKO():
			return false
	return true
	
# Called when the node enters the scene tree for the first time.
func _ready():
	# workaround for editor bug
	for child in get_children():
		if child is CharacterBase:
			child.connect("characterChosenAsTarget",on_target_chosen)
			child.connect("cursorHoveringOnCharacter",on_target_hovering)
			members.push_back(child)
	setPosition(screenPosition)
	pass # Replace with function body.

func reloadPartyMembers():
	members.clear()
	for child in get_children():
		if child is CharacterBase:
			child.connect("characterChosenAsTarget",on_target_chosen)
			child.connect("cursorHoveringOnCharacter",on_target_hovering)
			members.push_back(child)
	setPosition(screenPosition)
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	pass
	
func setCustomCharacterPositions(positionArray):
	customPositions = positionArray.duplicate()
	setPosition(screenPosition)

func enableTargeting(includeDeadCharacters : bool, onlyDeadCharacters:bool):
	for member in members:
		if (member.isKO() and (includeDeadCharacters or onlyDeadCharacters)) or \
			(!member.isKO() and !onlyDeadCharacters):
				member.toggleTargeting(true)
		
func disableTargeting():
	for member in members:
		member.toggleTargeting(false)
		
func removeChildren():
	for character in get_children():
		character.disconnect("characterChosenAsTarget",on_target_chosen)
		character.disconnect("cursorHoveringOnCharacter",on_target_hovering)
		remove_child(character)

func removeChildrenSignals():
	for character in get_children():
		character.disconnect("characterChosenAsTarget",on_target_chosen)
		character.disconnect("cursorHoveringOnCharacter",on_target_hovering)

func getHighlightedCharacterName():
	return highlightedCharacterName
	
func on_target_hovering(characterName : String):
	highlightedCharacterName = characterName

func on_target_chosen(character : CharacterBase):
	emit_signal("characterChosenAsTarget", character)
