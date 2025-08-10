class_name CharacterBase extends Node

enum AnimationState {Idle, Hurt, KO, Win, Attack, Special, Super, Civilian, Portrait}

# signals
signal characterChosenAsTarget(character : CharacterBase)
signal damageLabelAnimationOver
signal cursorHoveringOnCharacter(characterName : String)

@export var characterName : String
@export var characterUniqueName : String
@export var battleUIPanelOffset : Vector2 = Vector2(0., 86.)

@export var turnListIcon : Texture2D

@export var skills : Array[Skill] = []
@export var baseMaxHp : int = 100
var currentHp : int = 100
@export var baseMaxSp : int = 100
var currentSp : int = 100
@export var baseAtk : int = 10
@export var baseDef : int = 5
@export var baseSpc : int = 10
@export var baseSpd : int = 5
@export var baseAcc : int = 100
@export var baseEva : int = 0

@export var elemDef : Array[float] = [
	1.0,
	1.0,
	1.0,
	1.0,
	1.0,
	1.0,
	1.0,
	1.0,
	1.0,
	1.0,
]

@export var statusDef : Array[float] = [
	0.0,
	0.0,
	0.0,
	0.0,
	0.0,
	0.0,
	0.0,
	0.0,
	0.0,
	0.0,
]

var baseElemDef = {
#	Database.Element.None: 1.0,
#	Database.Element.Physical: 1.0,
#	Database.Element.Fire: 1.0,
#	Database.Element.Acid: 1.0,
#	Database.Element.Cold: 1.0,
#	Database.Element.Electric: 1.0
#	Database.Element.Light: 1.0,
#	Database.Element.Dark: 1.0,
#	Database.Element.Energy: 1.0,
}

var baseStatusDef = {
#	Database.Status.None: 0.0,
#	Database.Status.Death: 0.0,
#	Database.Status.Poison: 0.0,
#	Database.Status.Blind: 0.0,
#	Database.Status.Freeze: 0.0,
#	Database.Status.Stun: 0.0,
}

@export var initialStatusEffects : Array[StatusEffect] = []
@export var AIControls : AIController

var statusEffects = {}
var statusNameCycleTimeMs = 0
var statusNameCycleIndex = 0
var nameForUI

var maxHpModifier : float  = 1.0
var maxSpModifier : float = 1.0
var atkModifier : float = 1.0
var defModifier : float = 1.0
var spdModifier : float = 1.0
var spcModifier : float = 1.0
var accModifier : float = 1.0
var evaModifier : float = 1.0

var hpDamageToRecover : float = 0
var spDamageToRecover : float = 0

var elemDefModifier = {
	Database.Element.None: 1.0,
	Database.Element.Physical: 1.0,
	Database.Element.Fire: 1.0,
	Database.Element.Acid: 1.0,
	Database.Element.Cold: 1.0,
	Database.Element.Electric: 1.0,
	Database.Element.Light: 1.0,
	Database.Element.Dark: 1.0,
	Database.Element.Energy: 1.0,
}
var statusDefModifier = {
	Database.Status.None: 0.0,
	Database.Status.Death: 0.0,
	Database.Status.Poison: 0.0,
	Database.Status.Blind: 0.0,
	Database.Status.Freeze: 0.0,
	Database.Status.Stun: 0.0,
	Database.Status.PowerUpDef: 0.0,
	Database.Status.PowerDownDef: 0.0,
	Database.Status.PowerUpAtk: 0.0,
	Database.Status.PowerDownAtk: 0.0,
}
# callbacks
# targeting
func _on_battle_ui_panel_target_button_pressed():
	emit_signal("characterChosenAsTarget", self)
	
func _on_label_animation_over():
	emit_signal("damageLabelAnimationOver", 1)
	
func _on_target_panel_hovering(hoveringFlag : bool):
	if hoveringFlag:
		emit_signal("cursorHoveringOnCharacter", characterName)
	else:
		emit_signal("cursorHoveringOnCharacter", "")
	
func serialize():
	var dict = {}
	dict["HP"] = currentHp
	dict["SP"] = currentSp
	dict["maxHpModifier"] = maxHpModifier
	dict["maxSpModifier"] = maxSpModifier
	dict["atkModifier"] = atkModifier
	dict["spdModifier"] = spdModifier
	dict["accModifier"] = accModifier
	dict["evaModifier"] = evaModifier
	dict["spcModifier"] = spcModifier
	var index = 0
	for skill in skills:
		var label = "skill" + str(index)
		dict[label] = skill.skillUniqueName
		index += 1
	index = 0
	for status in statusEffects:
		var label = "status" + str(index)
		dict[label] = status.uniqueName
		label = "status" + str(index) + "turn"
		dict[label] = status.turnCounter
		index += 1
	return dict

func deserialize(dict : Dictionary):
	currentHp = dict["HP"]
	currentSp = dict["SP"]
	maxHpModifier = dict["maxHpModifier"] 
	maxSpModifier = dict["maxSpModifier"] 
	atkModifier = dict["atkModifier"] 
	spdModifier = dict["spdModifier"] 
	accModifier = dict["accModifier"] 
	evaModifier = dict["evaModifier"] 
	spcModifier = dict["spcModifier"]
	var index = 0
	var skillFound : bool = true
	skills.clear()
	while (skillFound):
		if dict.has("skill" + str(index)):
			var skill = GlobalValues.gameDatabase.skills[dict["skill" + str(index)]]
			skills.push_back(skill.duplicate())
			index += 1
		else:
			skillFound = false
	index = 0
	var statusFound : bool = true
	statusEffects.clear()
	while (statusFound):
		if dict.has("status" + str(index)):
			var uniqueName = dict["status" + str(index)]
			var state = GlobalValues.gameDatabase.statusEffects[uniqueName]
			statusEffects[state.type] = state.duplicate()
			var label = "status" + str(index) + "turn"
			statusEffects[state.type].turnCount = dict[label]
			index += 1
		else:
			statusFound = false

# Called when the node enters the scene tree for the first time.
func _ready():
	for status in initialStatusEffects:
		statusEffects[status.type] = status
	currentHp = getMaxHp()
	currentSp = getMaxSp()
	toggleTargeting(false)
	toggleBattleUI(false)
	clampStats()
	nameForUI = characterName
	for index in range(0, elemDef.size()):
		baseElemDef[index] = elemDef[index]
	for index in range(0, statusDef.size()):
		baseStatusDef[index] = statusDef[index]
	if get_node_or_null("SpriteManager"):
		if not $SpriteManager.is_connected("targetPanelHovering",_on_target_panel_hovering):
			$SpriteManager.connect("targetPanelHovering", _on_target_panel_hovering)
	if get_node_or_null("SpriteManager/BattleUIPanel"):
		if not $SpriteManager/BattleUIPanel.is_connected("targetPanelHovering",_on_target_panel_hovering):
			$SpriteManager/BattleUIPanel.connect("targetPanelHovering", _on_target_panel_hovering)
	if get_node_or_null("SpriteManager/DamageLabel") != null:
		if not $SpriteManager/DamageLabel.is_connected("animationFinished",_on_label_animation_over):
			$SpriteManager/DamageLabel.connect("animationFinished", _on_label_animation_over)
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if get_node_or_null("AudioPlayerSFX") != null:
		$AudioPlayerSFX.volume_db = GlobalValues.gameSettings.getSFXVolumeDb()
	updateBattleUI(delta)
	pass
	
func updateBattleUI(delta = 0):
	statusNameCycleTimeMs += floor(delta * 1000)
	if !statusEffects.is_empty():
		if (statusNameCycleTimeMs > GlobalValues.gameDatabase.statusCycleTimeMs):
			statusNameCycleTimeMs -=  GlobalValues.gameDatabase.statusCycleTimeMs
			statusNameCycleIndex += 1
			if statusNameCycleIndex >= statusEffects.size():
				statusNameCycleIndex = -1
				nameForUI = characterName
			else:
				nameForUI = statusEffects[statusEffects.keys()[statusNameCycleIndex]].shortName
	else:
		nameForUI = characterName
	if get_node_or_null("SpriteManager/BattleUIPanel") != null:
		$SpriteManager/BattleUIPanel.position.x = battleUIPanelOffset.x
		#$SpriteManager/BattleUIPanel.position.y = $SpriteManager.position.y + battleUIPanelOffset.y
		$SpriteManager/BattleUIPanel.position.y = battleUIPanelOffset.y
		$SpriteManager/BattleUIPanel.updateInfo(nameForUI, formatHpText(), str(getSp()))

func toggleBattleUI(visibleFlag : bool):
	if get_node_or_null("SpriteManager/BattleUIPanel") != null:
		$SpriteManager/BattleUIPanel.visible = visibleFlag
		
func toggleTargeting(activeFlag : bool):
#	if get_node_or_null("SpriteManager/TargetCross") != null:
#		$SpriteManager/TargetCross.visible = visibleFlag
	#$SpriteManager/BattleUIPanel.toggleTargeting(activeFlag)
	$SpriteManager.toggleTargeting(activeFlag)

func setScreenPosition(newPosition):
	$SpriteManager.position = newPosition

func getScreenRelativePosition():
	return $SpriteManager.position

func getScreenGlobalPosition():
	return $SpriteManager.global_position

func triggerDamageAnimation():
	setAnimation(AnimationState.Hurt)
	await get_tree().create_timer(1).timeout

func showDamage(damage, damageType : Database.DamageType, superEffective : bool = false):
	if get_node_or_null("SpriteManager/DamageLabel") != null:
		if(damageType == Database.DamageType.Hp or damageType == Database.DamageType.Both):
			$SpriteManager/DamageLabel.showHpDamage(damage, superEffective)
		else:
			$SpriteManager/DamageLabel.showSpDamage(damage)

func showMiss():
	if get_node_or_null("SpriteManager/DamageLabel") != null:
		$SpriteManager/DamageLabel.showText("MISS!")
		
func showNewStatus(statusName : String):
	if get_node_or_null("SpriteManager/DamageLabel") != null:
		$SpriteManager/DamageLabel.showText("+" + statusName)
		
func showExpiredStatus(statusName : String):
	if get_node_or_null("SpriteManager/DamageLabel") != null:
		$SpriteManager/DamageLabel.showText("-" + statusName)
		
func update():
	# tick down status effects
	var statusToRemove : Array[Database.Status] = []
	var hpDamagePerTick = 0
	var spDamagePerTick = 0
	for status in statusEffects.values():
		if status.expired():
			statusToRemove.push_back(status.type)
			showExpiredStatus(status.effectName)
			if get_node_or_null("SpriteManager/DamageLabel") != null:
				await $SpriteManager/DamageLabel.animationFinished
		else:
			hpDamagePerTick += status.hpDamagePerTick
			hpDamagePerTick += status.hpDamagePerTickPercent * getMaxHp() / 100
			spDamagePerTick += status.spDamagePerTick
			spDamagePerTick += status.spDamagePerTickPercent * getMaxSp() / 100
		status.tickDown()
	for statusType in statusToRemove:
		removeStatus(statusType)
	statusToRemove.clear()
	if hpDamagePerTick != 0:
		damageHp(hpDamagePerTick)
		if (hpDamagePerTick > 0):
			triggerDamageAnimation()
		showDamage(hpDamagePerTick, Database.DamageType.Hp)
		if get_node_or_null("SpriteManager/DamageLabel") != null:
			await $SpriteManager/DamageLabel.animationFinished
	if !isKO():
		if spDamagePerTick != 0:
			damageSp(spDamagePerTick)
			if (spDamagePerTick > 0):
				triggerDamageAnimation()
			showDamage(spDamagePerTick, Database.DamageType.Sp)
			if get_node_or_null("SpriteManager/DamageLabel") != null:
				await $SpriteManager/DamageLabel.animationFinished
	
func isKO():
	return currentHp <= 0

func isAlive():
	return !isKO()

func getMaxHp():
	return int(baseMaxHp * maxHpModifier)

func getHp():
	return max(currentHp, 0)
	
func getHpRatio():
	return float(getHp()) / getMaxHp()

func formatHpText():
	if isKO():
		return "[color=#ff0000]KO[/color]"
	elif getHp() <= 0.10 * getMaxHp():
		return "[color=#ff0000]" + str(getHp()) + "[/color]"
	elif getHp() <= 0.25 * getMaxHp():
		return "[color=#ffff00]" + str(getHp()) + "[/color]"
	else:
		return "[color=#ffffff]" + str(getHp()) + "[/color]"

func getMaxSp():
	return int(baseMaxSp * maxSpModifier)

func getSp():
	return max(currentSp, 0)

func addHp(value):
	currentHp += value
	currentHp = max(0, min(currentHp, getMaxHp()))
	# clear all status effects on KO
	if isKO():
		statusEffects.clear()

func addSp(value):
	currentSp += value
	currentSp = max(0, min(currentSp, getMaxSp()))

func damageHp(value):
	addHp(-value)

func damageSp(value):
	addSp(-value)

func getElemDef(elementId : Database.Element):
	if (baseElemDef.has(elementId) and elemDefModifier.has(elementId)):
		var baseValue = float(baseElemDef[elementId] * elemDefModifier[elementId])
		for status in statusEffects.values():
			if status.elementDefModifier.has(elementId):
				baseValue *= status.elementDefModifier[elementId]
		return baseValue
	else:
		if baseElemDef.has(elementId):
			return baseElemDef[elementId]
		else:
			return 0.0

func getStatusDef(statusId : Database.Status):
	if (baseStatusDef.has(statusId) and statusDefModifier.has(statusId)):
		var baseValue = float(baseStatusDef[statusId] + statusDefModifier[statusId])
		for status in statusEffects.values():
			if status.statusDefModifier.has(statusId):
				baseValue += status.statusDefModifier[statusId]
		return baseValue
	else:
		if baseStatusDef.has(statusId):
			return baseStatusDef[statusId]
		else:
			return 0.0

func getAtk():
	var value = (baseAtk * atkModifier)
	for status in statusEffects.values():
		value *= status.atkModifier
	return int(max(0, value))

func getAcc():
	var value = (baseAcc * accModifier) + int(getSpd() / 10.)
	for status in statusEffects.values():
		value *= status.accModifier
	return int(max(0, value))
	
func getDef():
	var value = baseDef * defModifier
	for status in statusEffects.values():
		value *= status.defModifier
	return int(max(0, value))
	
func getSpd():
	var value = (baseSpd * spdModifier)
	for status in statusEffects.values():
		value *= status.spdModifier
	return int(max(0, value))

func getEva():
	var value = (baseEva * evaModifier) + int(getSpd() / 10.)
	for status in statusEffects.values():
		value *= status.evaModifier
	return int(max(0, value))

func getSpc():
	var value = (baseSpc * spcModifier)
	for status in statusEffects.values():
		value *= status.spcModifier
	return int(max(0, value))

func clampStats():
	currentHp = max(0, min(currentHp, getMaxHp()))
	currentSp = max(0, min(currentSp, getMaxSp()))

func addStatus(status : StatusEffect):
	statusEffects[status.type] = status.duplicate()

func removeStatus(statusType : Database.Status):
	if statusEffects.has(statusType):
		statusEffects.erase(statusType)
		
func addStatsMultiplier(value):
	maxHpModifier += value
	maxSpModifier += value
	atkModifier += value
	defModifier += value
	spdModifier += value
	spcModifier += value
	accModifier += value
	evaModifier += value
	
func addBaseStatsMultiplier(value):
	maxHpModifier += value
	maxSpModifier += value
	atkModifier += value
	defModifier += value
	spcModifier += value
		
func canAct():
	for status in statusEffects.values():
		if status.restriction == Database.RestrictionType.NoSkills:
			return false
	return !isKO()

func canUseSkill(skill : Skill):
	if skill.hpCost > getHp() or skill.spCost > getSp():
		return false
	for status in statusEffects.values():
		if status.restriction == Database.RestrictionType.NoSkills:
			return false
		elif skill.isPhysical() and status.restriction == Database.RestrictionType.NoPhysical:
			return false
		elif !skill.isPhysical() and status.restriction == Database.RestrictionType.OnlyPhysical:
			return false
	return true
	
func getRandomSkill():
	var randomSkills : Array[Skill] = []
	if skills.is_empty():
		return null
	for skill in skills:
		if canUseSkill(skill):
			randomSkills.push_back(skill)
	if randomSkills.is_empty():
		return null
	var index : int = GlobalValues.rng.randi() % randomSkills.size()
	return randomSkills[index]
	
func selectTurnAction(turn : int, friendlyParty : Party, opponentParty : Party):
	if AIControls != null:
		return AIControls.selectSkill(self, turn, friendlyParty, opponentParty)
	else:
		return getRandomSkill()
		
func setAnimation(newAnimationState : AnimationState):
	$SpriteManager.setAnimation(newAnimationState)
	if isKO() and newAnimationState != AnimationState.KO:
		$SpriteManager.queueAnimation(AnimationState.KO)
	elif !isKO() and newAnimationState != AnimationState.Win:
		$SpriteManager.queueAnimation(AnimationState.Idle)
		
func recoverAll():
	statusEffects.clear()
	currentHp = getMaxHp()
	currentSp = getMaxSp()
	setAnimation(CharacterBase.AnimationState.Idle)
	for status in initialStatusEffects:
		statusEffects[status.type] = status

func resetModifiers():
	for elem in GlobalValues.gameDatabase.Elements:
		elemDefModifier[elem] = 1.0
	for status in GlobalValues.gameDatabase.Statuses:
		statusDefModifier[status] = 0.0

func resetCharacterValues():
	maxHpModifier = 1.0
	maxSpModifier = 1.0
	atkModifier = 1.0
	defModifier = 1.0
	spdModifier = 1.0
	spcModifier = 1.0
	accModifier = 1.0
	evaModifier = 1.0
	resetModifiers()
	recoverAll()
