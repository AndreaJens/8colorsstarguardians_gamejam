class_name BattleManager extends Node

@export_category("Fighters")
@export var playerParty : Party
@export var enemyParty : Party
@export_category("UI")
@export var turnLabel : RichTextLabel
@export var skillMenu : SkillMenu
@export var turnList : TurnList
@export var retreatButton : Node2D
@export_category("Escape")
@export var allowEscape : bool = true
@export var minTurnsBeforeEscape : int = 5
@export var minKOPartyMemberForEscape : int = 1
@export var retreatButtonTextActive : String = "Retreat"
@export var retreatButtonTextDisabled : String = "XXX"
@export_category("Sounds")
@export var playSoundOnMenuSelection : bool = false
@export var victoryChime : AudioStream
@export var defeatChime : AudioStream
@export var menuDecisionSFX : AudioStream
@export var soundPlayer : AudioStreamPlayer
@export_category("Music")
@export var musicPlayer : AudioStreamPlayer
@export var battleMusic : AudioStream
@export var battleMusicFinal : AudioStream
@export_category("Animations")
@export var animationPlayer : AnimationPlayer
@export_category("Background")
@export var sceneTransition : Node2D
@export var backgroundNode : Sprite2D
@export_category("Settings")
@export var healPartiesAtBattleStart : bool = true
@export var turnDurationTicks : int = 1000
@export var controlEnemies : bool = false
@export var singleTargetAlwaysRandom : bool = false
@export var autoBattlePlayers : bool = false
@export var saveAfterEveryBattle : bool = true

var battlers : Array[CharacterBase] = []
var activeBattleTicks : Array[int] = []
var activeBattlers : Array[int] = []
var numberOfTurnsElapsedPerCharacter : Array[int] = []
var globalTurnNumber = 0
var internalTurnNumber = 0
var processingTurn = false
var endOfBattle = false
var firstTurnTimer = 0
var criticalPitchShift = false
var processingCharacter = false
var processingDamagePopups = 0
var playersConcede = false

# Called when the node enters the scene tree for the first time.
func _ready():
	initialize()

func initialize():	
	GlobalValues.processPostBattleDefeat = false
	GlobalValues.processPostBattleVictory = false
	globalTurnNumber = GlobalValues.totalNumberOfTurns
	# load party members from global variables, if needed
	if playerParty.get_child_count() == 0:
		for charName in GlobalValues.partyMembers:
			playerParty.add_child(
				GlobalValues.playableCharacters[charName])
		if GlobalValues.currentBossIndex == 8:
			playerParty.viewportSize.x += 192
			for charName in GlobalValues.nonPartyMembers:
				playerParty.add_child(
					GlobalValues.playableCharacters[charName])
		playerParty.reloadPartyMembers()
	if enemyParty.get_child_count() == 0:
		for path in GlobalValues.gameDatabase.bosses[GlobalValues.currentBossIndex]:
			var s = ResourceLoader.load(path)
			enemyParty.add_child(s.instantiate())
		enemyParty.reloadPartyMembers()
	
	if playerParty:
		playerParty.setPosition(Vector2(480, 440))
	if enemyParty:
		var enemyPartyPosition = Vector2(480, 340)
		enemyParty.setPosition(enemyPartyPosition)
		if GlobalValues.gameDatabase.bossPartyPlacementY.has(GlobalValues.currentBossIndex):
			enemyPartyPosition = Vector2(480, 
				GlobalValues.gameDatabase.bossPartyPlacementY[GlobalValues.currentBossIndex])
			enemyParty.setPosition(enemyPartyPosition)
		if GlobalValues.gameDatabase.bossPartyCustomPositions.has(GlobalValues.currentBossIndex):
			enemyParty.setCustomCharacterPositions(
				GlobalValues.gameDatabase.bossPartyCustomPositions[GlobalValues.currentBossIndex]
			)
	
	if GlobalValues.gameDatabase.bossPartyBackgroundTexture.has(GlobalValues.currentBossIndex):
		backgroundNode.texture = load(
			GlobalValues.gameDatabase.bossPartyBackgroundTexture[GlobalValues.currentBossIndex])
	# fill the battler array for further use
	for member in playerParty.members:
		member.toggleBattleUI(true)
		battlers.push_back(member)
		activeBattleTicks.push_back(0)
		numberOfTurnsElapsedPerCharacter.push_back(0)
		if healPartiesAtBattleStart:
			member.recoverAll()
		else:
			if !member.isKO():
				member.setAnimation(CharacterBase.AnimationState.Idle)
	for member in enemyParty.members:
		member.toggleBattleUI(true)
		battlers.push_back(member)
		activeBattleTicks.push_back(0)
		numberOfTurnsElapsedPerCharacter.push_back(0)
		if healPartiesAtBattleStart:
			member.recoverAll()
		else:
			if !member.isKO():
				member.setAnimation(CharacterBase.AnimationState.Idle)
	turnLabel.text = "BEGIN!"
	if GlobalValues.currentBossIndex == 8:
		musicPlayer.stream = battleMusicFinal
	else:
		musicPlayer.stream = battleMusic
	musicPlayer.play()
	turnList.visible = false
	skillMenu.visible = false
	retreatButton.visible = false
	if sceneTransition != null:
		sceneTransition.visible = true
		sceneTransition.get_node("AnimationPlayer").play("fade_out")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	musicPlayer.volume_db = GlobalValues.gameSettings.getMusicVolumeDb()
	soundPlayer.volume_db = GlobalValues.gameSettings.getSFXVolumeDb()
	if firstTurnTimer < 2:
		firstTurnTimer += delta
	else:
		if !processingTurn and !processingDamagePopups and !endOfBattle:
			advanceTurn()
			processTurn()
			
func playSelectionSound():
	if playSoundOnMenuSelection:
		soundPlayer.stream = menuDecisionSFX
		soundPlayer.play()
			
func processEndOfBattle():
	if sceneTransition != null:
		sceneTransition.visible = true
		sceneTransition.get_node("AnimationPlayer").play("fade_in")
	await get_tree().create_timer(2).timeout
	if enemyParty.defeated():
		GlobalValues.enemyDefeated[GlobalValues.currentBossIndex] = true
		GlobalValues.processPostBattleVictory = true
		GlobalValues.awardSkills = true
	else:
		GlobalValues.numberOfGameOvers += 1
		GlobalValues.processPostBattleDefeat = true
	if saveAfterEveryBattle:
		GlobalValues.hasToSaveGame = true
	for battler in battlers:
		if !battler.statusEffects.is_empty():
			var cloneAry =  battler.statusEffects.values().duplicate()
			for status in cloneAry:
				if status.removeAfterBattle:
					battler.removeStatus(status.type)
			
	# do this to keep the characters as global objects for later use
	playerParty.removeChildren()
	#enemyParty.removeChildrenSignals()
	for enemy in enemyParty.members:
		enemy.queue_free()
	SceneManager.goto_scene_type(SceneManager.SceneType.EnemySelection)
	
func advanceTurn():
	turnList.setNewTurnOrder(globalTurnNumber, turnDurationTicks, battlers, activeBattleTicks)
	if enemyParty.criticalAverageHp() and !criticalPitchShift:
		animationPlayer.stop()
		animationPlayer.play("pitch_shift")
		criticalPitchShift = true
		#musicPlayer.pitch_scale = 1.2
	if !endOfBattle:
		activeBattlers.clear()
		if enemyParty.defeated(): 
			turnList.visible = false
			skillMenu.visible = false
			retreatButton.visible = false
			musicPlayer.stop()
			turnLabel.text = "Victory!"
			soundPlayer.stream = victoryChime
			soundPlayer.play()
			for member in playerParty.members:
				if !member.isKO():
					member.setAnimation(CharacterBase.AnimationState.Win)
			endOfBattle = true
			await get_tree().create_timer(2).timeout
			processEndOfBattle()
		elif playerParty.defeated() or playersConcede:
			turnList.visible = false
			skillMenu.visible = false
			retreatButton.visible = false
			musicPlayer.stop()
			turnLabel.text = "Defeat..."
			soundPlayer.stream = defeatChime
			soundPlayer.play()
			endOfBattle = true
			await get_tree().create_timer(2).timeout
			processEndOfBattle()
		else:
			while activeBattlers.is_empty():
				for index in range(0, battlers.size()):
					if !battlers[index].isKO():
						activeBattleTicks[index] += battlers[index].getSpd()
						if activeBattleTicks[index] >= turnDurationTicks:
							activeBattlers.push_back(index)
							activeBattleTicks[index] -= turnDurationTicks
			if !activeBattlers.is_empty() and !turnList.visible:
				turnList.visible = true

func selectDefaultTarget(character : CharacterBase, skillToUse: Skill, 
						friendlyParty : Party, opponentParty : Party):
	var targets : Array[CharacterBase] = []
	if(skillToUse.targetType == Database.TargetType.AllEnemies):
		for member in opponentParty.members:
			if ((skillToUse.targetDeadBattlers and member.isKO()) or 
			(!skillToUse.targetDeadBattlers and !member.isKO())):
				targets.push_back(member)
	elif (skillToUse.targetType == Database.TargetType.AllAllies):
		for member in friendlyParty.members:
			if ((skillToUse.targetDeadBattlers and member.isKO()) or 
			(!skillToUse.targetDeadBattlers and !member.isKO())):
				targets.push_back(member)
	elif (skillToUse.targetType == Database.TargetType.All):
		for member in friendlyParty.members:
			if ((skillToUse.targetDeadBattlers and member.isKO()) or 
			(!skillToUse.targetDeadBattlers and !member.isKO())):
				targets.push_back(member)
		for member in opponentParty.members:
			if ((skillToUse.targetDeadBattlers and member.isKO()) or 
			(!skillToUse.targetDeadBattlers and !member.isKO())):
				targets.push_back(member)
	elif (skillToUse.targetType == Database.TargetType.Self):
		targets.push_back(character)
	elif (skillToUse.targetType == Database.TargetType.Random or 
		(skillToUse.targetType == Database.TargetType.Single)):
		if skillToUse.targetAllyFirst:
			targets.push_back(friendlyParty.selectRandomAliveTarget())
		else:
			targets.push_back(opponentParty.selectRandomAliveTarget())
	return targets

func processTargeting(characterIndex : int, skillToUse : Skill):
	var targets : Array[CharacterBase] = []
	if characterIndex < playerParty.size():
		if (!autoBattlePlayers and !singleTargetAlwaysRandom and
			advancedTargetSelectionRules(skillToUse, playerParty, enemyParty)):
			targets = await selectAdvancedTarget(skillToUse, playerParty, enemyParty)
		else:
			targets = selectDefaultTarget(battlers[characterIndex], 
						skillToUse, playerParty, enemyParty)
	else:
		if (controlEnemies and !singleTargetAlwaysRandom and
			advancedTargetSelectionRules(skillToUse, enemyParty, playerParty)):
			targets = await selectAdvancedTarget(skillToUse, enemyParty, playerParty)
		else:
			targets = selectDefaultTarget(battlers[characterIndex], 
						skillToUse, enemyParty, playerParty)
	return targets

func advancedTargetSelectionRules(skillToUse : Skill, friendlyParty : Party, opponentParty : Party):
	return (skillToUse.targetType == Database.TargetType.Single and
			!skillToUse.targetDeadBattlers and
			((skillToUse.targetAllyFirst and friendlyParty.numberOfAliveMembers() > 1) or
			(!skillToUse.targetAllyFirst and opponentParty.numberOfAliveMembers() > 1))
			) or (skillToUse.targetType == Database.TargetType.Single and 
			skillToUse.targetDeadBattlers and
			((skillToUse.targetAllyFirst and friendlyParty.numberOfDeadMembers() > 1) or
			(!skillToUse.targetAllyFirst and opponentParty.numberOfDeadMembers() > 1))
			)

func selectAdvancedTarget(skillToUse: Skill, friendlyParty : Party, opponentParty : Party):
	skillMenu.visible = true
	skillMenu.showSkillName("Choose target")
	var targets : Array[CharacterBase] = []
	if skillToUse.targetAllyFirst:
		friendlyParty.enableTargeting(false, skillToUse.targetDeadBattlers)
		var target = await friendlyParty.characterChosenAsTarget
		playSelectionSound()
		targets.push_back(target)
	else:
		opponentParty.enableTargeting(false, skillToUse.targetDeadBattlers)
		var target = await opponentParty.characterChosenAsTarget
		playSelectionSound()
		targets.push_back(target)
	friendlyParty.disableTargeting()
	opponentParty.disableTargeting()
	skillMenu.visible = false
	return targets
	
func selectBackupRandomTarget(skillToUse : Skill, friendlyParty : Party, opponentParty : Party):
	var newTarget = null
	if (skillToUse.targetType == Database.TargetType.Single or 
	skillToUse.targetType == Database.TargetType.Random):
		if (skillToUse.targetDeadBattlers):
			if (skillToUse.targetAllyFirst):
				newTarget = friendlyParty.selectRandomDeadTarget()
			else:
				newTarget = opponentParty.selectRandomDeadTarget()
		else:
			if (skillToUse.targetAllyFirst):
				newTarget = friendlyParty.selectRandomAliveTarget()
			else:
				newTarget = opponentParty.selectRandomAliveTarget()
	return newTarget
	
func processSkillEffect(characterIndex : int, skillToUse : Skill, target : CharacterBase):
	var success = checkSkillSuccess(battlers[characterIndex], skillToUse, target)
	if success:
		await applySkillEffect(battlers[characterIndex], skillToUse, target)
	else:
		target.showMiss()
		return true
	return success

func processCharacterAction(characterIndex : int, 
							skillToUse : Skill, 
							targets : Array[CharacterBase],
							friendlyParty : Party,
							opponentParty : Party):
	paySkillCost(battlers[characterIndex], skillToUse)
	# influence the battle ticks depending on the skill and
	# reflect it in the turn order
	activeBattleTicks[characterIndex] += skillToUse.speed
	#turnList.setNewTurnOrder(originalTurnNumber, turnDurationTicks,
	#						battlers, activeBattleTicks)
	var success = false
	skillMenu.visible = true
	skillMenu.showSkillName(skillToUse.skillName)
	var targetSize = targets.size() * skillToUse.repetitionTimes
	var processedTargets = 0
	for i in range(0, skillToUse.repetitionTimes):
		battlers[characterIndex].setAnimation(skillToUse.skillCastAnimation)
		await get_tree().create_timer(skillToUse.durationSeconds).timeout
		if i > 0 and skillToUse.targetType == Database.TargetType.Random and targets.size():
			var newTarget = selectBackupRandomTarget(skillToUse, friendlyParty, opponentParty)
			processSkillEffect(characterIndex, skillToUse, newTarget)
			processedTargets += 1
		else:
			for target in targets:
				if (target.isKO() and skillToUse.targetDeadBattlers) or \
				(!target.isKO() and !skillToUse.targetDeadBattlers): 
					processSkillEffect(characterIndex, skillToUse, target)
					processedTargets += 1
				else:
					var newTarget = selectBackupRandomTarget(skillToUse, friendlyParty, opponentParty)
					if !newTarget:
						processedTargets += 1
						target.showMiss()
					else:
						processSkillEffect(characterIndex, skillToUse, newTarget)
						processedTargets += 1
		await get_tree().create_timer(skillToUse.waitTimeAfterExecutionSeconds).timeout
		if (friendlyParty.defeated() or opponentParty.defeated()):
			processedTargets = targetSize
			break
	battlers[characterIndex].hpDamageToRecover = int(
		battlers[characterIndex].hpDamageToRecover * skillToUse.fractionVampirizedDamage)
	battlers[characterIndex].spDamageToRecover = int(
		battlers[characterIndex].spDamageToRecover * skillToUse.fractionVampirizedDamage)
	if battlers[characterIndex].hpDamageToRecover != 0:
		var dmg = -int(battlers[characterIndex].hpDamageToRecover)
		battlers[characterIndex].damageHp(dmg)
		battlers[characterIndex].showDamage(dmg, Database.DamageType.Hp)
		await battlers[characterIndex].damageLabelAnimationOver
	if battlers[characterIndex].spDamageToRecover != 0:
		var dmg = -int(battlers[characterIndex].spDamageToRecover)
		battlers[characterIndex].damageSp(dmg)
		battlers[characterIndex].showDamage(dmg, Database.DamageType.Sp)
		await battlers[characterIndex].damageLabelAnimationOver
	battlers[characterIndex].hpDamageToRecover = 0
	battlers[characterIndex].spDamageToRecover = 0
	skillMenu.visible = false
	if processedTargets == targetSize:
		success = true
	return success

func processBattler(index : int):
	numberOfTurnsElapsedPerCharacter[index] += 1
	globalTurnNumber += 1
	internalTurnNumber += 1
	GlobalValues.totalNumberOfTurns += 1
	turnLabel.text = "Turn " + str(globalTurnNumber) + ": " + battlers[index].characterName
	#if index < playerParty.size():
	var success = false
	if battlers[index].canAct():
		turnList.setTurnCharacterIndex(index)
		skillMenu.visible = false
		var skillToUse : Skill = null
		var skillTargetStructure = null
		var designatedTargets : Array[CharacterBase] = []
		if ((index < playerParty.size() and !autoBattlePlayers) or controlEnemies):
			toggleRetreatButton()
			if index < playerParty.size():
				skillMenu.setCharacter(battlers[index], playerParty, enemyParty)
			else:
				skillMenu.setCharacter(battlers[index], enemyParty, playerParty)
			skillMenu.visible = true
			skillMenu.showSkillList()
			var skillIndex = await skillMenu.on_skill_choice
			playSelectionSound()
			if skillIndex >= 0:
				skillToUse = battlers[index].skills[skillIndex]
			retreatButton.visible = false
			skillMenu.visible = false
		else:
			#skillToUse = battlers[index].getRandomSkill()
			if index < playerParty.size(): 
				skillTargetStructure = battlers[index].selectTurnAction(
					numberOfTurnsElapsedPerCharacter[index],
					playerParty,
					enemyParty
					)
			else:
				skillTargetStructure = battlers[index].selectTurnAction(
					numberOfTurnsElapsedPerCharacter[index],
					enemyParty,
					playerParty
					)
			if skillTargetStructure is Array:
				skillToUse = skillTargetStructure[0]
				for k in range(1, skillTargetStructure.size()):
					designatedTargets.push_back(skillTargetStructure[k])
			elif skillTargetStructure is Skill:
				skillToUse = skillTargetStructure
		if playersConcede:
			success = true
		else:
			var targets : Array[CharacterBase] = []
			if designatedTargets.is_empty():
				targets = await processTargeting(index, skillToUse)
			else:
				targets = designatedTargets
			if !targets.is_empty():
				if index < playerParty.size(): 
					success = await processCharacterAction(index, skillToUse, 
									targets, playerParty, enemyParty)
				else:
					success = await processCharacterAction(index, skillToUse, 
									targets, enemyParty, playerParty)
	else:
		success = true
	#battlers[index].update()
	#await get_tree().create_timer(0.2).timeout
	return success

func processTurn():
	if !activeBattlers.is_empty():
		processingTurn = true
		var charactersToProcess = activeBattlers.size()
		var charactersProcessed = 0
		while activeBattlers.size() > 0:
			if (enemyParty.defeated() or playerParty.defeated() or playersConcede):
				charactersProcessed = charactersToProcess
				processingTurn = false
				activeBattlers.clear()
				break
			var index = activeBattlers.pop_front()
			var success = await processBattler(index)
			if success:
				if !(enemyParty.defeated() or playerParty.defeated() or playersConcede):
					await battlers[index].update()
				#await get_tree().create_timer(0.2).timeout
				charactersProcessed += 1
		if charactersProcessed == charactersToProcess:
			processingTurn = false

func paySkillCost(user : CharacterBase, skill : Skill):
	user.damageHp(skill.hpCost)
	user.damageSp(skill.spCost)

func checkSkillSuccess(user : CharacterBase, skill : Skill, target : CharacterBase):
	var baseAccuracy = (user.getAcc() * skill.accuracy) / 100
	var baseEvasion = target.getEva()
	var accuracyDelta = baseAccuracy - baseEvasion
	var randChance = GlobalValues.rng.randi_range(0, 100)
	return randChance <= accuracyDelta

func applySkillEffect(user : CharacterBase, skill : Skill, target : CharacterBase):
	# apply damage
	var internalDamagePopups = 0
	var targetWasKO = target.isKO()
	if skill.canDealDamage():
		var baseDamage : float = (
			skill.damage + 
			user.getAtk() * skill.atkRatio + 
			user.getSpc() * skill.spcRatio
			)
		var variance : float = (
			1.0 + 
			GlobalValues.rng.randf_range(-skill.randomVariance, skill.randomVariance) / 2
			)
		var baseDefence = target.baseDef * skill.defRatio
		var damage = (
			(baseDamage - baseDefence)
			)
		if baseDamage > 0:
			damage = max(0, damage)
		else:
			damage = min(0, damage)
		var elementalRatio = elementalCorrection(target, skill)
		var superEffective : bool = elementalRatio > 1
		damage = damage * variance * elementalRatio
		var damageType = Database.DamageType.None
		if skill.canDamageHp():
			user.hpDamageToRecover += damage
			target.damageHp(damage)
			damageType = Database.DamageType.Hp
			if baseDamage != 0:
				if damage > 0:
					target.setAnimation(CharacterBase.AnimationState.Hurt)
				elif targetWasKO and target.isAlive():
					target.setAnimation(CharacterBase.AnimationState.Idle)
				target.showDamage(damage, damageType, superEffective)
				processingDamagePopups += 1
				internalDamagePopups += 1
				await target.damageLabelAnimationOver
		if !target.isKO():
			if skill.canDamageSp():
				user.spDamageToRecover += damage
				target.damageSp(damage)
				damageType = Database.DamageType.Sp
				if baseDamage != 0:
					if damage > 0:
						target.setAnimation(CharacterBase.AnimationState.Hurt)
					target.showDamage(damage, damageType)
					processingDamagePopups += 1
					internalDamagePopups += 1
					await target.damageLabelAnimationOver
	# apply statuses
	if !target.isKO():
		var statusRemoved = false
		if skill.canRemoveStatus():
			for statusEffectType in skill.removesStatusEffects:
				if target.statusEffects.has(statusEffectType):
					processingDamagePopups += 1
					internalDamagePopups += 1
					target.showExpiredStatus(target.statusEffects[statusEffectType].effectName)
					target.removeStatus(statusEffectType)
					await target.damageLabelAnimationOver
					statusRemoved = true
					processingDamagePopups -= 1
					internalDamagePopups -= 1
			if !skill.canApplyStatus() and !statusRemoved and !skill.canDealDamage():
				target.showMiss()
		if skill.canApplyStatus():
			var statusApplied = false
			for statusEffect in skill.statusEffects:
				var statusDef = target.getStatusDef(statusEffect.type)
				var statusChance = 1.0 - statusDef
				if statusChance > 0:
					var randChance = GlobalValues.rng.randf_range(0, 1)
					if randChance < statusChance:
						statusApplied = true
						target.addStatus(statusEffect)
						processingDamagePopups += 1
						internalDamagePopups += 1
						if statusEffect.negativeStatus:
							target.setAnimation(CharacterBase.AnimationState.Hurt)
						target.showNewStatus(statusEffect.effectName)
						await target.damageLabelAnimationOver
						processingDamagePopups -= 1
						internalDamagePopups -= 1
			if !statusRemoved and !statusApplied and !skill.canDealDamage():
				target.showMiss()
	processingDamagePopups -= internalDamagePopups
	#if hadNegativeEffect:
		#target.setAnimation(CharacterBase.AnimationState.Hurt)
	
func elementalCorrection(target : CharacterBase, skill : Skill):
	var elementVal : float = 1.0
	for elem in skill.elements:
		elementVal *= target.getElemDef(elem)
	return elementVal

func _on_retreat_button_pressed():
	playersConcede = true
	
func toggleRetreatButton():
	if (GlobalValues.currentBossIndex < 8 and
		(internalTurnNumber >= minTurnsBeforeEscape or 
		playerParty.numberOfDeadMembers() >= minKOPartyMemberForEscape)):
		retreatButton.get_node("Container/Button").disabled = false
		retreatButton.get_node("Container/Label").text = retreatButtonTextActive
		retreatButton.visible = true
	else:
		retreatButton.get_node("Container/Button").disabled = true
		retreatButton.get_node("Container/Label").text = retreatButtonTextDisabled
		retreatButton.visible = false
