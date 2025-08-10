class_name SkillMenu extends Node2D

var skillLabels : Array[RichTextLabel] = []
var buttons : Array[TextureButton] = []
var skillIsUsable: Array[bool] = []
var skillDescriptions: Array[String] = []
var selectedSkillIndex = -1
var windowMoved : bool = false

signal on_skill_choice(index : int)

func showFullWindowForSelectionScreen(character):
	$SkillNameWindow.setText(character.characterName, Database.Alignment.Center)
	$SkillNameWindow.visible = true
	if !windowMoved:
		windowMoved = true
		$SkillNameWindow.position.y -= $SkillNameWindow.size.y
		position.y += $SkillNameWindow.size.y
	$SkillDescriptionWindow.setText("", Database.Alignment.Center)
	for skillLabel in skillLabels:
		skillLabel.text = ""
	var index = 0
	skillDescriptions.clear()
	for skill in character.skills:
		skillIsUsable.push_back(true)
		skillDescriptions.push_back(skill.skillDescription)
		skillLabels[index].text = formatSkillName(skill.skillName, true)
		skillLabels[index+1].text = formatSkillCost(skill.hpCost, skill.spCost, true)
		index += 2
	for buttonIndex in range(0, buttons.size()):
		if buttonIndex >= character.skills.size():
			buttons[buttonIndex].visible = false
			buttons[buttonIndex].disabled = true
		else:
			buttons[buttonIndex].visible = true
			buttons[buttonIndex].disabled = false

func showSkillName(skillName):
	$SkillList.visible = false
	$SkillDescriptionWindow.visible = false
	$SkillNameWindow.visible = true
	$SkillNameWindow.setText(skillName, Database.Alignment.Center)

func showSkillList():
	$SkillList.visible = true
	$SkillDescriptionWindow.visible = true
	$SkillNameWindow.visible = false

func setSkill(skill : Skill):
	$SkillNameWindow.setText(skill.skillName, Database.Alignment.Center)
	$SkillDescriptionWindow.setText(skill.skillDescription, Database.Alignment.Center)

func setCharacter(character : CharacterBase, friendlyParty : Party, opponentPary : Party):
	skillIsUsable.clear()
	skillDescriptions.clear()
	$SkillNameWindow.setText(character.characterName, Database.Alignment.Center)
	$SkillDescriptionWindow.setText("", Database.Alignment.Center)
	for skillLabel in skillLabels:
		skillLabel.text = ""
	var index = 0
	for skill in character.skills:
		var canUseSkill = character.canUseSkill(skill)
		if skill.targetAllyFirst and skill.targetDeadBattlers and friendlyParty.numberOfDeadMembers() == 0:
			canUseSkill = false
		elif !skill.targetAllyFirst and skill.targetDeadBattlers and opponentPary.numberOfDeadMembers() == 0:
			canUseSkill = false
		skillIsUsable.push_back(canUseSkill)
		skillDescriptions.push_back(skill.skillDescription)
		skillLabels[index].text = formatSkillName(skill.skillName, canUseSkill)
		skillLabels[index+1].text = formatSkillCost(skill.hpCost, skill.spCost, canUseSkill)
		index += 2
	for buttonIndex in range(0, buttons.size()):
		if buttonIndex >= character.skills.size():
			buttons[buttonIndex].visible = false
			buttons[buttonIndex].disabled = true
		else:
			buttons[buttonIndex].visible = true
			buttons[buttonIndex].disabled = false

func getChosenSkillIndex():
	return selectedSkillIndex

func formatSkillName(text : String, canUseSkill : bool):
	if !canUseSkill:
		return "[left][color=#ff0000]" + text + "[/color][/left]"
	else:
		return "[left]" + text + "[/left]"
	
func formatSkillCost(hpCost : int, spCost : int, canUseSkill : bool):
	if hpCost > 0:
		if !canUseSkill:
			return "[right][color=#ff0000]" + str(hpCost) + " HP[/color][/right]"
		else:
			return "[right][color=#ffff00]" + str(hpCost) + " HP[/color][/right]"
	elif spCost > 0:
		if !canUseSkill:
			return "[right][color=#ff0000]" + str(spCost) + " SP[/color][/right]"
		else:
			return "[right][color=#00ffff]" + str(spCost) + " SP[/color][/right]"
	else:
		return "" 

# Called when the node enters the scene tree for the first time.
func _ready():
	#$SkillNameWindow.setFontSize(32)
	#$SkillDescriptionWindow.setFontSize(22)
	var buttonIndex = 0
	for child in $SkillList.get_children():
		if child is RichTextLabel:
			child.clear()
			skillLabels.push_back(child)
		elif child is SkillButton:
			child.index = buttonIndex
			child.connect("skillHovered", _on_skill_hovered)
			child.connect("skillNotHovered", _on_skill_not_hovered)
			child.connect("skillSelected", _on_skill_selected)
			buttonIndex += 1
			buttons.push_back(child)
	
	#pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	pass
	
func sendSelectSkillSignal():
	if(selectedSkillIndex >= skillIsUsable.size() || !skillIsUsable[selectedSkillIndex]):
		selectedSkillIndex = -1
		return
	else:
		emit_signal("on_skill_choice", selectedSkillIndex)
		
func _on_skill_selected(index):
	selectedSkillIndex = index
	sendSelectSkillSignal()

func _on_skill_hovered(index):
	fillDescription(index)

func _on_skill_not_hovered():
	fillDescription(-1)

func fillDescription(index : int):
	if skillDescriptions.size() > index and index >= 0:
		var skillDescription = skillDescriptions[index]
		$SkillDescriptionWindow.setText(skillDescription, Database.Alignment.Center)
	else:
		$SkillDescriptionWindow.setText("")


func _on_retreat_button_pressed():
	emit_signal("on_skill_choice", -1)
