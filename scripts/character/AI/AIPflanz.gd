extends AIController

func selectSkill(user : CharacterBase, turn : int, _friendlyParty : Party, _opponentParty : Party):
	var statusSkillName = "PoisionPollen"
	var attackSkillName = "StickyNet"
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
	
	return user.getRandomSkill()
