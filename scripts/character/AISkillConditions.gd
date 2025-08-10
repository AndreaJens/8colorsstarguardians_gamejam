class_name AISkillConditions extends Resource

@export var frequency : int = 100
@export var fromTurn : int = 0
@export var toTurn : int = -1
@export var everyNTurns : int = 1
@export var maxHpRatio : float = 1.
@export var minHpRatio : float = 0.
@export var minAliveAllyPartyMembers : int = 0
@export var minDeadAllyPartyMembers : int = 0
@export var minAliveEnemyPartyMembers : int = 0
@export var minDeadEnemyPartyMembers : int = 0

func requirementsFulfilled(user : CharacterBase, 
							skillToCheck : Skill, 
							turnCounter : int, 
							friendlyParty : Party, 
							opponentParty : Party):
	if !user.canUseSkill(skillToCheck):
		return false
	var turnConditions = turnConditionFulfilled(turnCounter)
	var enemyPartyConditions = opponentPartyConditionsFulfilled(opponentParty)
	var friendlyPartyConditions = friendlyPartyConditionsFulfilled(friendlyParty)
	var hpConditions = hpConditionsFulfilled(user)
	return hpConditions and turnConditions and friendlyPartyConditions and enemyPartyConditions
	
func hpConditionsFulfilled(user: CharacterBase):
	var hpRatio : float = float(user.getHp()) / user.getMaxHp()
	return hpRatio >= minHpRatio and hpRatio <= maxHpRatio
	
func potentialTargetConditions(user : CharacterBase, 
								skillToCheck : Skill, 
								friendlyParty : Party, 
								opponentParty : Party):
	if skillToCheck.targetType == Database.TargetType.Self:
		# healing skill?
		if skillToCheck.damage < 0:
			if (skillToCheck.damageType == Database.DamageType.Hp):
					if user.getHp() == user.getMaxHp():
						return false
			elif (skillToCheck.damageType == Database.DamageType.Sp):
					if user.getSp() == user.getMaxSp():
						return false
			elif (skillToCheck.damageType == Database.DamageType.Both):
					if user.getSp() == user.getMaxSp() and user.getHp() == user.getMaxHp():
						return false
	if (skillToCheck.targetType == Database.TargetType.Single or 
		skillToCheck.targetType == Database.TargetType.Random):
		# healing skill?
		var potentialTarget = false
		if skillToCheck.damage < 0:
			for member in friendlyParty.members:
				if (skillToCheck.damageType == Database.DamageType.Hp):
						if user.getHp() < user.getMaxHp():
							potentialTarget = true
				elif (skillToCheck.damageType == Database.DamageType.Sp):
						if user.getSp() < user.getMaxSp():
							potentialTarget = true
				elif (skillToCheck.damageType == Database.DamageType.Both):
						if user.getSp() < user.getMaxSp() or user.getHp() < user.getMaxHp():
							potentialTarget = true
		elif skillToCheck.damage == 0:
			pass
		else:
			potentialTarget = true
		return potentialTarget
	return true

func friendlyPartyConditionsFulfilled(friendlyParty : Party):
	if friendlyParty.numberOfAliveMembers() < minAliveAllyPartyMembers:
		return false
	if friendlyParty.numberOfDeadMembers() < minDeadEnemyPartyMembers:
		return false
	return true
	
func opponentPartyConditionsFulfilled(opponentParty : Party):
	if opponentParty.numberOfAliveMembers() < minAliveEnemyPartyMembers:
		return false
	if opponentParty.numberOfDeadMembers() < minDeadEnemyPartyMembers:
		return false
	return true
	
func turnConditionFulfilled(turnCounter : int):
	if turnCounter < fromTurn:
		return false
	if toTurn >= 0 and turnCounter > toTurn:
		return false
	if everyNTurns <= 0 and turnCounter != fromTurn:
		return false 
	if everyNTurns > 0 and (turnCounter - fromTurn) % everyNTurns != 0:
		return false
	return true
