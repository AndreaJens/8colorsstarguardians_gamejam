extends AIController

func selectSkill(user : CharacterBase, turn : int, _friendlyParty : Party, opponentParty : Party):
	var salvoSkillName = "NapalmRain"
	var attackSkillName = "NapalmFlare"
	var skillDict = {}
	for skill in user.skills:
		if (skill.skillUniqueName == salvoSkillName):
			skillDict[salvoSkillName] = skill
		elif (skill.skillUniqueName == attackSkillName):
			skillDict[attackSkillName] = skill
	
	if turn == 1 and user.canUseSkill(skillDict[attackSkillName]):
		return skillDict[attackSkillName]
	elif turn == 2:
		return getRandomHighLevelSkill(user, skillDict)
	
	var numAliveOpponents = 0
	for member in opponentParty.members:
		if member.isAlive():
			numAliveOpponents += 1
	
	if numAliveOpponents == 1 and user.canUseSkill(skillDict[attackSkillName]):
		return skillDict[attackSkillName]
	
	return user.getRandomSkill()

func getRandomHighLevelSkill(user : CharacterBase, skillDict):
	var randomSkills : Array[Skill] = []
	for skill in skillDict.values():
		if user.canUseSkill(skill):
			randomSkills.push_back(skill)
	if randomSkills.is_empty():
		return user.getRandomSkill()
	var index : int = GlobalValues.rng.randi() % randomSkills.size()
	return randomSkills[index]
