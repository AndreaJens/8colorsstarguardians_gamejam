extends AIController

func selectSkill(user : CharacterBase, _turn : int, friendlyParty : Party, _opponentParty : Party):
	var reizSkillName = "Energize"
	var attackSkillName = "BaseAttack"
	var breathSkillName = "StormBreath"
	var skillDict = {}
	var offenceSkillDict = {}
	for skill in user.skills:
		if (skill.skillUniqueName == reizSkillName):
			skillDict[reizSkillName] = skill
		elif (skill.skillUniqueName == attackSkillName):
			skillDict[attackSkillName] = skill
			offenceSkillDict[attackSkillName] = skill
		elif (skill.skillUniqueName == breathSkillName):
			skillDict[breathSkillName] = skill
			offenceSkillDict[breathSkillName] = skill
	
	if user.canUseSkill(skillDict[reizSkillName]) and friendlyParty.numberOfDeadMembers() != 0:
		return skillDict[reizSkillName]
	elif user.getHpRatio() <= 0.25 and user.canUseSkill(skillDict[breathSkillName]):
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
