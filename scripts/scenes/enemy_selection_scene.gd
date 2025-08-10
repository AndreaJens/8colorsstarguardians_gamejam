extends Node2D

@export_category("Settings")
@export var centeredBossScreen = true
@export var baseOffsetX = 64
@export var showPlayerParty = true
@export var restoreActivePartyHealth = true
@export var restoreReservePartyHealth = true
@export var unlockAllSkillsDebug = false
@export var skillWindowTimeoutS : float = 2

@export_category("Party")
@export var playerParty : Party
@export var reserveParty : Party
@export var playerPartyPosition = Vector2(760, 420)
@export var reservePartyPosition = Vector2(760, 240)

@export_category("UI Elements")
@export var buttonLabel : Label
@export var swapLabel1 : Label
@export var swapLabel2 : Label
@export var swapLabelSign : Label
@export var editPartyButton : TextureButton
@export var backToMenuButton : TextureButton
@export var turnCountdownLabel : RichTextLabel
@export var messageBox : MessageBox
@export var messageList : MessageList

@export_category("Edit Party Button")
@export var editPartyText : String = "Edit Party"
@export var cancelPartyEditText : String = "Exit Editing"
@export var editCompleteText : String = "Confirm"
@export var backToMenuText : String = "Back to Menu"

@export_category("Audio")
@export var musicPlayer : AudioStreamPlayer
@export var soundPlayer : AudioStreamPlayer
@export var newSkillChime : AudioStream
@export var selectionChime : AudioStream
@export var confirmChime : AudioStream
@export var backgroundMusic : AudioStream

var buttons : Array[BossButton] = []
var panels : Array[PanelContainer] = []

var panelSize : int = 132
var panelSeparation : int = 28

var partySelection : bool = false
var initiateSwap : bool = false
var processingSwap : bool = false
var characterToSwap1 : CharacterBase = null
var characterToSwap1Name : String
var characterToSwap2 : CharacterBase = null
var characterToSwap2Name : String
var processNewSkills : bool = false
var processingMessage : bool = false
var saveAfterQuotes : bool = false
var messagesToProcess = []

# Called when the node enters the scene tree for the first time.
func _ready():
	musicPlayer.volume_db = GlobalValues.gameSettings.getMusicVolumeDb()
	soundPlayer.volume_db = GlobalValues.gameSettings.getSFXVolumeDb()
	for child in $BossSelector.get_children():
		if child is PanelContainer:
			child.visible = true
			panels.push_back(child)
			for grandchild in child.get_children():
				if grandchild is BossButton:
					grandchild.disabled = false
					grandchild.connect("pressed", grandchild._on_button_pressed)
					grandchild.connect("bossSelected", _on_boss_selected)
					grandchild.buttonIndex = buttons.size()
					buttons.push_back(grandchild)
	var screenOffsetX = (960 - (panelSize * 3 + panelSeparation * 2)) / floor(2)
	var screenOffsetY = (540 - (panelSize * 3 + panelSeparation * 2)) / floor(2)
	if !centeredBossScreen:
		screenOffsetX = baseOffsetX
	for index in range(0,8):
		var effectiveIndex = index
		if index > 3:
			effectiveIndex += 1
		var x = screenOffsetX + (panelSeparation + panelSize) * (effectiveIndex % 3)
		var y = screenOffsetY + (panelSeparation + panelSize) * (effectiveIndex / floor(3))
		panels[index].set_position(Vector2(x, y))
		if GlobalValues.enemyDefeated[index]:
			buttons[index].disabled = true
			panels[index].get_node("BossIconDefeated").visible = true
	# last boss panel position
	var effectiveIndex = 3
	var lastBossX = screenOffsetX + (panelSeparation + panelSize) * (effectiveIndex % 3)
	var lastBossY = screenOffsetY + (panelSeparation + panelSize) * (effectiveIndex / floor(3))
	turnCountdownLabel.set_position(Vector2(lastBossX + 96, lastBossY + 16))
	panels[panels.size()-1].set_position(Vector2(lastBossX, lastBossY))
	panels[panels.size()-1].visible = false
	buttons[panels.size()-1].disabled = true
			#child.connect("characterChosenAsTarget",on_target_chosen)
			#members.push_back(child)
	if showPlayerParty:
		if playerParty.get_child_count() == 0:
			for charName in GlobalValues.partyMembers:
				playerParty.add_child(
					GlobalValues.playableCharacters[charName])
			playerParty.reloadPartyMembers()
			#playerParty.setPosition(Vector2(64,0))
		for member in playerParty.members:
			member.toggleBattleUI(true)
			if restoreActivePartyHealth:
				member.recoverAll()
			if member.isAlive():
				member.setAnimation(CharacterBase.AnimationState.Idle)
			else:
				member.setAnimation(CharacterBase.AnimationState.KO)
		$Party.set_position(playerPartyPosition)
		var globalPosFirstActor = playerParty.members[0].getScreenRelativePosition()
		globalPosFirstActor.x -= 54
		globalPosFirstActor.y += 96
		$Party/BackToMenuButton.position = globalPosFirstActor
		globalPosFirstActor.x += 62
		$Party/PartyButtonContainer.set_position(globalPosFirstActor)
		var globalPos = $Party/BackToMenuButton.global_position
		globalPos.y = screenOffsetY + 2
		globalPos.x = globalPos.x + 4
		$Party/NewSkillContainer.set_global_position(globalPos)
		$Party/NewSkillContainer.visible = false
		$PartySwitch.visible = false
		backToMenuButton.visible = true
		if reserveParty.get_child_count() == 0:
			for charName in GlobalValues.nonPartyMembers:
				reserveParty.add_child(
					GlobalValues.playableCharacters[charName])
			reserveParty.reloadPartyMembers()
			#playerParty.setPosition(Vector2(64,0))
		for member in reserveParty.members:
			member.toggleBattleUI(true)
			if restoreReservePartyHealth:
				member.recoverAll()
			if member.isAlive():
				member.setAnimation(CharacterBase.AnimationState.Idle)
			else:
				member.setAnimation(CharacterBase.AnimationState.KO)
		$PartySwitch.set_position(reservePartyPosition)
	$SceneTransition.visible = true
	# message box
	setupMessageBox()
	if GlobalValues.storyMode:
		turnCountdownLabel.visible = false
	else:
		turnCountdownLabel.visible = true
	musicPlayer.stream = backgroundMusic
	musicPlayer.play()
	$SceneTransition.get_node("AnimationPlayer").play("fade_out")
	if unlockAllSkillsDebug:
		for i in range(0,8):
			unlockSkill(i)
			
func setupMessageBox():
	messageBox.visible = false
	messageBox.position.x = 480 - messageBox.getSize().x / 2
	messageBox.position.y = 32

func setNewMessage(newMessage : Message):
	messageBox.setSpeakerName(newMessage.speaker, newMessage.speakerColor)
	messageBox.setPortraitTexture(newMessage.portrait)
	messageBox.setText(newMessage.text)

func _on_boss_selected(index : int):
	GlobalValues.currentBossIndex = index
	if GlobalValues.gameDatabase.bosses.has(GlobalValues.currentBossIndex):
		backToMenuButton.disabled = true
		$Party/PartyButtonContainer/PartyChangeButton.disabled = true
		playConfirmChime()
		musicPlayer.stop()
		$SceneTransition.visible = true
		$SceneTransition.get_node("AnimationPlayer").play("fade_in")
		await get_tree().create_timer(1.3).timeout
		playerParty.removeChildren()
		reserveParty.removeChildren()
		SceneManager.goto_scene_type(SceneManager.SceneType.Battle)
	else:
		playSelectionChime()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	if processingMessage:
		pass
	else:
		updateTurnCountdownLabel()
		musicPlayer.volume_db = GlobalValues.gameSettings.getMusicVolumeDb()
		soundPlayer.volume_db = GlobalValues.gameSettings.getSFXVolumeDb()
		if GlobalValues.awardSkills:
			GlobalValues.awardSkills = false
			$Party/PartyButtonContainer/PartyChangeButton.disabled = true
			if GlobalValues.gameDatabase.skillsUnlocked.has(GlobalValues.currentBossIndex):
				processNewSkills = true
			disableBossButtons()
			await get_tree().create_timer(1.0).timeout
			await unlockSkill(GlobalValues.currentBossIndex)
			enableBossButtons()
			$Party/PartyButtonContainer/PartyChangeButton.disabled = false
			if GlobalValues.hasToSaveGame:
				GlobalValues.saveGameData()
				saveAfterQuotes = true
				GlobalValues.hasToSaveGame = false
		else:
			if GlobalValues.hasToSaveGame:
				GlobalValues.saveGameData()
				saveAfterQuotes = true
				GlobalValues.hasToSaveGame = false
		if !playerParty.highlightedCharacterName.is_empty():
			swapLabel2.text = playerParty.highlightedCharacterName + " "
		elif !reserveParty.highlightedCharacterName.is_empty():
			swapLabel2.text = reserveParty.highlightedCharacterName + " "
		else:
			swapLabel2.text = ""
#		if (swapLabel1.text + " " == " " + swapLabel2.text):
#			swapLabel2.text = ""
		if !processNewSkills:
			if !GlobalValues.storyMode:
				saveAfterQuotes = false
				GlobalValues.processPostBattleDefeat = false
				GlobalValues.processPostBattleVictory = false
			elif GlobalValues.processPostBattleDefeat:
				if (GlobalValues.bossMessagesShown[GlobalValues.currentBossIndex]):
					GlobalValues.processPostBattleDefeat = false
				else:
					messagesToProcess = messageList.getBossDefeatMessageArray(GlobalValues.currentBossIndex)
					if !messagesToProcess.is_empty():
						processingMessage = true
						disableBossButtons()
						$Party/PartyButtonContainer/PartyChangeButton.disabled = true
						await get_tree().create_timer(1.0).timeout
						var tempMessage = messagesToProcess.pop_front()
						setNewMessage(tempMessage)
						GlobalValues.bossMessagesShown[GlobalValues.currentBossIndex] = true
						messageBox.visible = true
					else:
						GlobalValues.processPostBattleDefeat = false
						if saveAfterQuotes:
							GlobalValues.saveGameData()
							saveAfterQuotes = false
			elif GlobalValues.processPostBattleVictory:
					messagesToProcess = messageList.getBossVictoryMessageArray(GlobalValues.currentBossIndex)
					if !messagesToProcess.is_empty():
						processingMessage = true
						disableBossButtons()
						$Party/PartyButtonContainer/PartyChangeButton.disabled = true
						await get_tree().create_timer(1.0).timeout
						var tempMessage = messagesToProcess.pop_front()
						setNewMessage(tempMessage)
						messageBox.visible = true
					else:
						GlobalValues.processPostBattleVictory = false
						if saveAfterQuotes:
							GlobalValues.saveGameData()
							saveAfterQuotes = false
			else:
				saveAfterQuotes = false
		if (!processingMessage and !processNewSkills and
			!GlobalValues.processPostBattleVictory and
			!GlobalValues.processPostBattleDefeat and 
			!GlobalValues.hasToSaveGame):
			backToMenuButton.disabled = false
		else:
			backToMenuButton.disabled = true

func _on_party_change_button_pressed():
	if !partySelection:
		playConfirmChime()
		swapLabel1.text = ""
		swapLabel2.text = ""
		characterToSwap1 = null
		characterToSwap1Name = ""
		characterToSwap2 = null
		characterToSwap2Name = ""
		$PartySwitch.visible = true
		partySelection = true
		for member in reserveParty.members:
			member.toggleTargeting(true)
		for member in playerParty.members:
			member.toggleTargeting(true)
		buttonLabel.text = editCompleteText
		disableBossButtons()
	else:
		playConfirmChime()
		swapLabel1.text = ""
		swapLabel2.text = ""
		characterToSwap1 = null
		characterToSwap1Name = ""
		characterToSwap2 = null
		characterToSwap2Name = ""
		partySelection = false
		for member in reserveParty.members:
			member.toggleTargeting(false)
		for member in playerParty.members:
			member.toggleTargeting(false)
		$PartySwitch.visible = false
		buttonLabel.text = editPartyText
		enableBossButtons()
		
func playSelectionChime():
	soundPlayer.stream = selectionChime
	soundPlayer.play()
		
func playConfirmChime():
	soundPlayer.stream = confirmChime
	soundPlayer.play()

func updateTurnCountdownLabel():
	if GlobalValues.storyMode:
		turnCountdownLabel.visible = false
	else:
		turnCountdownLabel.visible = true
		var turns = GlobalValues.maxNumberOfTurnsBeforeLastBoss - GlobalValues.totalNumberOfTurns
		if turns < int(GlobalValues.maxNumberOfTurnsBeforeLastBoss * 10 / 100.):
			turnCountdownLabel.text = "[center][color=#ff0000]" + str(turns) + "[/color][/center]"
		elif turns < int(GlobalValues.maxNumberOfTurnsBeforeLastBoss * 25 / 100.):
			turnCountdownLabel.text = "[center][color=#ffff00]" + str(turns) + "[/color][/center]"
		else:
			turnCountdownLabel.text = "[center]" + str(turns) + "[/center]"
		
func disableBossButtons():
	for index in range(0,buttons.size()):
		buttons[index].disabled = true		

func enableBossButtons():
	for index in range(0,buttons.size()):
		buttons[index].disabled =  GlobalValues.enemyDefeated[index]
		
func unlockSkill(bossId):
	if GlobalValues.gameDatabase.skillsUnlocked.has(bossId):
		var cells = GlobalValues.gameDatabase.skillsUnlocked[bossId].duplicate()
		processNewSkills = true
		var skillsToProcess = cells.size()
		var skillsProcessed = 0
		for i in range(0, skillsToProcess):
			var skillCell = cells[0]
			var characterName = skillCell[0]
			var skillUniqueName = skillCell[1]
			var skipFlag : bool = false
			for skill in GlobalValues.playableCharacters[characterName].skills:
				if skill.skillUniqueName == skillUniqueName:
					skipFlag = true
			if !skipFlag:
				GlobalValues.playableCharacters[characterName].skills.push_back(
					GlobalValues.gameDatabase.skills[skillUniqueName])
				soundPlayer.stream = newSkillChime
				soundPlayer.play()
				$Party/NewSkillContainer.visible = true
				var skillText = (GlobalValues.playableCharacters[characterName].characterName +
						" learned " + GlobalValues.gameDatabase.skills[skillUniqueName].skillName +
						"!")
				$Party/NewSkillContainer/textLabel.text = skillText
				await get_tree().create_timer(skillWindowTimeoutS).timeout
				$Party/NewSkillContainer.visible = false
				if i != skillsToProcess - 1:
					await get_tree().create_timer(0.3).timeout
			cells.pop_front()
			skillsProcessed += 1
		if skillsProcessed == skillsToProcess:
			processNewSkills = false
			$Party/NewSkillContainer.visible = false

func reloadParties():
	playerParty.members.clear()
	reserveParty.members.clear()
	playerParty.removeChildren()
	reserveParty.removeChildren()
	for charName in GlobalValues.partyMembers:
		playerParty.add_child(
			GlobalValues.playableCharacters[charName])
	playerParty.reloadPartyMembers()
	for charName in GlobalValues.nonPartyMembers:
		reserveParty.add_child(
			GlobalValues.playableCharacters[charName])
	reserveParty.reloadPartyMembers()

func swapCharacters(character1Name : String, character2Name : String):
	if reserveParty.hasMember(character1Name) and reserveParty.hasMember(character2Name):
		var i = GlobalValues.nonPartyMembers.find(character1Name)
		var j = GlobalValues.nonPartyMembers.find(character2Name)
		GlobalValues.nonPartyMembers[i] = character2Name
		GlobalValues.nonPartyMembers[j] = character1Name
		reloadParties()
	elif playerParty.hasMember(character1Name) and playerParty.hasMember(character2Name):
		var i = GlobalValues.partyMembers.find(character1Name)
		var j = GlobalValues.partyMembers.find(character2Name)
		GlobalValues.partyMembers[i] = character2Name
		GlobalValues.partyMembers[j] = character1Name
		reloadParties()
	elif playerParty.hasMember(character1Name) and reserveParty.hasMember(character2Name):
		var i = GlobalValues.partyMembers.find(character1Name)
		var j = GlobalValues.nonPartyMembers.find(character2Name)
		GlobalValues.partyMembers[i] = character2Name
		GlobalValues.nonPartyMembers[j] = character1Name
		reloadParties()
	elif playerParty.hasMember(character2Name) and reserveParty.hasMember(character1Name):
		var i = GlobalValues.partyMembers.find(character2Name)
		var j = GlobalValues.nonPartyMembers.find(character1Name)
		GlobalValues.partyMembers[i] = character1Name
		GlobalValues.nonPartyMembers[j] = character2Name
		reloadParties()
	return true

func _on_character_chosen_as_target(character : CharacterBase):
	if processingSwap:
		return
	if !initiateSwap:
		playSelectionChime()
		editPartyButton.disabled = true
		swapLabel1.text = ""
		swapLabel2.text = ""
		characterToSwap1 = character
		characterToSwap1Name = character.characterUniqueName
		swapLabel1.text = " " + character.characterName
		#character.toggleTargeting(false)
		swapLabel2.text = ""
		initiateSwap = true
		swapLabel1.visible = true
		swapLabel2.visible = true
		swapLabelSign.visible = true
		buttonLabel.visible = false
	else:
		playSelectionChime()
		processingSwap = true
		characterToSwap2 = character
		characterToSwap2Name = character.characterUniqueName
		swapLabel2.text = character.characterName + " "
		var swapSuccessful = swapCharacters(characterToSwap1Name, characterToSwap2Name)
		if swapSuccessful:
			characterToSwap1 = null
			characterToSwap1Name = ""
			characterToSwap2 = null
			characterToSwap2Name = ""
			swapLabel1.visible = false
			swapLabel2.visible = false
			swapLabelSign.visible = false
			buttonLabel.visible = true
			for member in reserveParty.members:
				member.toggleTargeting(true)
			for member in playerParty.members:
				member.toggleTargeting(true)
			initiateSwap = false
		else:
			characterToSwap2 = null
			characterToSwap2Name = ""
		editPartyButton.disabled = false
		processingSwap = false

func _on_button_pressed():
	#GlobalValues.saveSettings()
	GlobalValues.saveGameData()
	pass # Replace with function body.


func _on_load_button_pressed():
	GlobalValues.loadGameData()
	for index in range(0,8):
		if GlobalValues.enemyDefeated[index]:
			buttons[index].disabled = true
			panels[index].get_node("BossIconDefeated").visible = true
		else:
			buttons[index].disabled = false
			panels[index].get_node("BossIconDefeated").visible = false
	reloadParties()
	pass # Replace with function body.


func _on_message_box_advance_text_clicked():
	if messagesToProcess.is_empty():
		messageBox.visible = false
		enableBossButtons()
		$Party/PartyButtonContainer/PartyChangeButton.disabled = false
		processingMessage = false
		GlobalValues.processPostBattleDefeat = false
		GlobalValues.processPostBattleVictory = false
		if saveAfterQuotes:
			GlobalValues.saveGameData()
			saveAfterQuotes = false
	else:
		var tempMessage = messagesToProcess.pop_front()
		setNewMessage(tempMessage)

func _on_back_to_menu_button_pressed():
	if partySelection:
		playSelectionChime()
		characterToSwap1 = null
		characterToSwap1Name = ""
		characterToSwap2 = null
		characterToSwap2Name = ""
		swapLabel1.visible = false
		swapLabel2.visible = false
		swapLabelSign.visible = false
		buttonLabel.visible = true
		initiateSwap = false
		characterToSwap2 = null
		characterToSwap2Name = ""
		editPartyButton.disabled = false
		processingSwap = false
		partySelection = false
		for member in reserveParty.members:
			member.toggleTargeting(false)
		for member in playerParty.members:
			member.toggleTargeting(false)
		$PartySwitch.visible = false
		#buttonLabel.text = editPartyText
		enableBossButtons()
		buttonLabel.text = backToMenuText
	else:
		playSelectionChime()
		disableBossButtons()
		$Party/PartyButtonContainer/PartyChangeButton.disabled = true
		backToMenuButton.disabled = true
		playConfirmChime()
		musicPlayer.stop()
		$SceneTransition.visible = true
		$SceneTransition.get_node("AnimationPlayer").play("fade_in")
		await get_tree().create_timer(1.3).timeout
		playerParty.removeChildren()
		reserveParty.removeChildren()
		SceneManager.goto_scene_type(SceneManager.SceneType.Title)

func _on_back_to_menu_button_mouse_entered():
	if partySelection or initiateSwap:
		buttonLabel.text = cancelPartyEditText
		if initiateSwap:
			swapLabel1.visible = false
			swapLabel2.visible = false
			swapLabelSign.visible = false
			buttonLabel.visible = true
	else:
		buttonLabel.text = backToMenuText

func _on_back_to_menu_button_mouse_exited():
	if partySelection:
		buttonLabel.text = editCompleteText
		if initiateSwap:
			swapLabel1.visible = true
			swapLabel2.visible = true
			swapLabelSign.visible = true
			buttonLabel.visible = false
	else:
		buttonLabel.text = editPartyText
