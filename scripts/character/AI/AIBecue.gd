extends AIController

var selfDamage = false
const allTargetingSkillName : String = "BurningPyre"
const attackSkillName : String = "SolarFlare"
const powerUpSkillName : String = "Overheat"

func selectSkill(user : CharacterBase, turn : int, _friendlyParty : Party, _opponentParty : Party):

	var skillDictPhase1 = {}
	var skillDictPhase2 = {}
	for skill in user.skills:
		if (skill.skillUniqueName == allTargetingSkillName):
			skillDictPhase1[allTargetingSkillName] = skill
		elif (skill.skillUniqueName == attackSkillName):
			skillDictPhase1[attackSkillName] = skill
			skillDictPhase2[attackSkillName] = skill
		elif (skill.skillUniqueName == powerUpSkillName):
			skillDictPhase2[powerUpSkillName] = skill
	
	if user.statusEffects.has(Database.Status.PowerUpAtk):
		return skillDictPhase1[attackSkillName]
	
	if turn == 2 and user.canUseSkill(skillDictPhase1[attackSkillName]):
		#selfDamage = false
		return skillDictPhase1[attackSkillName]
	elif turn == 1 and user.canUseSkill(skillDictPhase1[allTargetingSkillName]):
		selfDamage = false
		if user.statusEffects.has(Database.Status.PowerDownDef):
			if user.statusEffects[Database.Status.PowerDownDef].uniqueName == "Invert":
				selfDamage = true
		return skillDictPhase1[allTargetingSkillName]
	
	if selfDamage:
		return getRandomSelectedSkill(user, skillDictPhase2)
	else:
		return getRandomSelectedSkill(user, skillDictPhase1)

func getRandomSelectedSkill(user : CharacterBase, skillDict):
	var randomSkills : Array[Skill] = []
	for skill in skillDict.values():
		if user.canUseSkill(skill):
			randomSkills.push_back(skill)
	if randomSkills.is_empty():
		return user.getRandomSkill()
	var index : int = GlobalValues.rng.randi() % randomSkills.size()
	if randomSkills[index].skillUniqueName == allTargetingSkillName:
		if user.statusEffects.has(Database.Status.PowerDownDef):
			if user.statusEffects[Database.Status.PowerDownDef].uniqueName == "Invert":
				selfDamage = true
	return randomSkills[index]
