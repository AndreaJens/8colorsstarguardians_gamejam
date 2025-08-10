extends AIController

var selfDamage = false
const allTargetingSkillName1 : String = "Emerald Moon Savior"
const allTargetingSkillName2 : String = "Emerald Moon Wave"
const attackSkillName : String = "Attack 3 Barion"
const powerUpSkillName : String = "Sharpen"
const hasteSkillName : String = "SpeedUp"
const reizSkillName : String = "MassRevive"

func selectSkill(user : CharacterBase, turn : int, friendlyParty : Party, _opponentParty : Party):

	var skillDict = {}
	var skillDictAllTargets = {}
	var skillDictMoves = {}
	var skillDictAttacks = {}
	var skillDictPhysicalAttacks = {}
	for skill in user.skills:
		if (skill.skillUniqueName == allTargetingSkillName1):
			skillDict[allTargetingSkillName1] = skill
			skillDictAllTargets[allTargetingSkillName1] = skill
			skillDictAttacks[allTargetingSkillName1] = skill
			skillDictPhysicalAttacks[allTargetingSkillName1] = skill
			skillDictMoves[allTargetingSkillName1] = skill
		elif (skill.skillUniqueName == allTargetingSkillName2):
			skillDict[allTargetingSkillName2] = skill
			skillDictAllTargets[allTargetingSkillName2] = skill
			skillDictAttacks[allTargetingSkillName2] = skill
			skillDictMoves[allTargetingSkillName2] = skill
		elif (skill.skillUniqueName == attackSkillName):
			skillDict[attackSkillName] = skill
			skillDictAttacks[attackSkillName] = skill
			skillDictPhysicalAttacks[attackSkillName] = skill
			skillDictMoves[attackSkillName] = skill
		elif (skill.skillUniqueName == powerUpSkillName):
			skillDict[powerUpSkillName] = skill
			skillDictMoves[attackSkillName] = skill
		elif (skill.skillUniqueName == hasteSkillName):
			skillDict[hasteSkillName] = skill
		elif (skill.skillUniqueName == reizSkillName):
			skillDict[reizSkillName] = skill
	
	var deadAllies = []
	for member in friendlyParty.members:
		if member.isKO():
			deadAllies.push_back(member.characterUniqueName)
	
	if user.statusEffects.has(Database.Status.PowerUpAtk):
		if user.getHpRatio() <= 0.25 and user.canUseSkill(skillDict[allTargetingSkillName1]):
			return skillDict[allTargetingSkillName1]
		else:
			return getRandomSelectedSkill(user, skillDictPhysicalAttacks)
	elif (user.getHpRatio() <= 0.35 and !user.statusEffects.has(Database.Status.None) and 
		user.canUseSkill(skillDict[hasteSkillName])):
		return skillDict[hasteSkillName]
	elif turn == 1  and user.canUseSkill(skillDict[allTargetingSkillName2]):
		return skillDict[allTargetingSkillName2]
	elif ((turn % 4 == 0 and friendlyParty.numberOfDeadMembers() > 1) or 
		(turn % 6 == 0 and friendlyParty.numberOfDeadMembers()  > 0) and
		user.canUseSkill(skillDict[reizSkillName])):
		return skillDict[reizSkillName]
	elif turn % 3 == 0:
		return getRandomSelectedSkill(user, skillDictAllTargets)
	elif turn % 5 == 0:
		return getRandomSelectedSkill(user, skillDictMoves)
	elif turn % 2 == 0:
		return getRandomSelectedSkill(user, skillDictPhysicalAttacks)
	
	return getRandomSelectedSkill(user, skillDictMoves)
	

func getRandomSelectedSkill(user : CharacterBase, skillDict):
	var randomSkills : Array[Skill] = []
	for skill in skillDict.values():
		if user.canUseSkill(skill):
			randomSkills.push_back(skill)
	if randomSkills.is_empty():
		return user.getRandomSkill()
	var index : int = GlobalValues.rng.randi() % randomSkills.size()
	return randomSkills[index]
