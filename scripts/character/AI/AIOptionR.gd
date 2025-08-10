extends AIController

func selectSkill(user : CharacterBase, _turn : int, friendlyParty : Party, _opponentParty : Party):
	var healSkillName = "Patch"
	var statusHealSkillName = "Heal"
	var selfDestructSkill = "SelfDestruct"
	var skillDict = {}
	for skill in user.skills:
		if (skill.skillUniqueName == healSkillName):
			skillDict[healSkillName] = skill
		elif (skill.skillUniqueName == statusHealSkillName):
			skillDict[statusHealSkillName] = skill
		elif (skill.skillUniqueName == selfDestructSkill):
			skillDict[selfDestructSkill] = skill
			
	for member in friendlyParty.members:
		if member.characterUniqueName == "Barion":
			if (member.statusEffects.has(Database.Status.PowerDownAtk) or
				member.statusEffects.has(Database.Status.PowerDownDef)):
				return [skillDict[statusHealSkillName], member]
			elif member.isKO():
				return skillDict[selfDestructSkill] 
			else:
				return [skillDict[healSkillName], member]
	
	
	return user.getRandomSkill()
