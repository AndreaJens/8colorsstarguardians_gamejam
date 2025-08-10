extends AIController

func selectSkill(user : CharacterBase, turn : int, friendlyParty : Party, opponentParty : Party):
	var stunSkill = "Stun"
	var restrictSkill = "Restrict"
	var barrierSkill = "Barrier"
	var selfDestructSkill = "SelfDestruct"
	var skillDict = {}
	for skill in user.skills:
		if (skill.skillUniqueName == stunSkill):
			skillDict[stunSkill] = skill		
		elif (skill.skillUniqueName == restrictSkill):
			skillDict[restrictSkill] = skill
		elif (skill.skillUniqueName == barrierSkill):
			skillDict[barrierSkill] = skill
		elif (skill.skillUniqueName == selfDestructSkill):
			skillDict[selfDestructSkill] = skill
			
	for member in friendlyParty.members:
		if member.characterUniqueName == "Barion":
			if member.isKO():
				return skillDict[selfDestructSkill] 
			elif !member.statusEffects.has(Database.Status.PowerUpDef):
				if (2 + turn) % 4 == 0:
					return [skillDict[barrierSkill], member]
	if turn % 3 == 0:
		return skillDict[restrictSkill]
	var possibleTargets = []
	for member in opponentParty.members:
		if member.statusEffects.has(Database.Status.PowerUpAtk):
			return [skillDict[stunSkill], member]
		if !member.statusEffects.has(Database.Status.Stun):
			possibleTargets.push_back(member)
	
	if possibleTargets.is_empty():
		return skillDict[stunSkill]
	else:
		var index : int = GlobalValues.rng.randi() % possibleTargets.size()
		return [skillDict[stunSkill], possibleTargets[index]]
