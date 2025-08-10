extends AIController

func selectSkill(user : CharacterBase, turn : int, _friendlyParty : Party, _opponentParty : Party):
	#var reizSkillName = "Energize"
	var attackSkillName = "BaseAttack"
	var breathSkillName = "IceBreath"
	var skillDict = {}
	var offenceSkillDict = {}
	for skill in user.skills:
		if (skill.skillUniqueName == attackSkillName):
			skillDict[attackSkillName] = skill
			offenceSkillDict[attackSkillName] = skill
		elif (skill.skillUniqueName == breathSkillName):
			skillDict[breathSkillName] = skill
			offenceSkillDict[breathSkillName] = skill
	
	if turn == 1 or (user.getHpRatio() <= 0.25 and user.canUseSkill(skillDict[breathSkillName])):
		return skillDict[breathSkillName]
	else:
		return getRandomAttackSkill(user, offenceSkillDict)
	
	#return user.getRandomSkill()

func getRandomAttackSkill(user : CharacterBase, skillDict):
	var randomSkills : Array[Skill] = []
	for skill in skillDict.values():
		if user.canUseSkill(skill):
			randomSkills.push_back(skill)
	if randomSkills.is_empty():
		return user.getRandomSkill()
	var index : int = GlobalValues.rng.randi() % randomSkills.size()
	return randomSkills[index]
