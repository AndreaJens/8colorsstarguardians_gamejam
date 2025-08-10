extends AIController

var selfDamage = false
const finalSkillName : String = "Shell Cannon"
const attackSkillName : String = "Attack 3 Crawbo"
const powerUpSkillName : String = "ShellShock"
const minorPowerUpSkillName : String = "Sharpen"
const cureSkillName : String = "Patch"

func selectSkill(user : CharacterBase, turn : int, _friendlyParty : Party, _opponentParty : Party):

	var skillDict = {}
	var skillDictRandom1 = {}
	var skillDictRandom2 = {}
	for skill in user.skills:
		if (skill.skillUniqueName == finalSkillName):
			skillDict[finalSkillName] = skill
		elif (skill.skillUniqueName == attackSkillName):
			skillDictRandom1[attackSkillName] = skill
			skillDictRandom2[attackSkillName] = skill
			skillDict[attackSkillName] = skill
		elif (skill.skillUniqueName == powerUpSkillName):
			skillDict[powerUpSkillName] = skill
		elif (skill.skillUniqueName == minorPowerUpSkillName):
			skillDict[minorPowerUpSkillName] = skill
			skillDictRandom1[minorPowerUpSkillName] = skill
			skillDictRandom2[minorPowerUpSkillName] = skill
		elif (skill.skillUniqueName == cureSkillName):
			skillDict[cureSkillName] = skill
			skillDictRandom2[cureSkillName] = skill
	if turn == 1:
		return skillDict[attackSkillName]
	if (user.statusEffects.has(Database.Status.PowerUpAtk) and 
		user.statusEffects[Database.Status.PowerUpAtk].uniqueName == "ShellShock" and 
		user.canUseSkill(skillDict[finalSkillName])):
		return skillDict[finalSkillName]
	elif user.statusEffects.has(Database.Status.PowerUpAtk):
		return skillDict[attackSkillName]
	elif (turn > 3 and !user.statusEffects.has(Database.Status.PowerUpAtk)  and 
		user.canUseSkill(skillDict[powerUpSkillName])):
		return skillDict[powerUpSkillName]
	elif user.getHpRatio() < 0.5:
		return getRandomSelectedSkill(user, skillDictRandom2)
	else:
		return getRandomSelectedSkill(user, skillDictRandom1)
	

func getRandomSelectedSkill(user : CharacterBase, skillDict):
	var randomSkills : Array[Skill] = []
	for skill in skillDict.values():
		if user.canUseSkill(skill):
			randomSkills.push_back(skill)
	if randomSkills.is_empty():
		return user.getRandomSkill()
	var index : int = GlobalValues.rng.randi() % randomSkills.size()
	return randomSkills[index]
