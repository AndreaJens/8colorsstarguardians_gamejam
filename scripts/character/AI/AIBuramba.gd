extends AIController

func selectSkill(user : CharacterBase, turn : int, _friendlyParty : Party, opponentParty : Party):
	var statusSkillName = "Slimy Water"
	var attackSkillName = "Attack 3"
	var skillDict = {}
	for skill in user.skills:
		if (skill.skillUniqueName == statusSkillName):
			skillDict[statusSkillName] = skill
		elif (skill.skillUniqueName == attackSkillName):
			skillDict[attackSkillName] = skill
	
	if (turn == 1) and user.canUseSkill(skillDict[statusSkillName]):
		return skillDict[statusSkillName]
	elif turn == 2 and user.canUseSkill(skillDict[attackSkillName]):
		return skillDict[attackSkillName]
	
	var sumSp = 0
	var hasStatusSlime = 1
	for member in opponentParty.members:
		if member.isAlive():
			sumSp += member.getSp()
			hasStatusSlime *= int(member.statusEffects.has(Database.Status.PowerDownDef))
	if (sumSp == 0 or hasStatusSlime) or not user.canUseSkill(skillDict[statusSkillName]):
		return skillDict[attackSkillName]
	
	return user.getRandomSkill()
