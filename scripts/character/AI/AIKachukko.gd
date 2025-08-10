extends AIController

func selectSkill(user : CharacterBase, turn : int, _friendlyParty : Party, _opponentParty : Party):
	var eyeBeamSkillName = "Evil Eye"
	var superEyeBeamSkillName = "Evil Eye Doble"
	var skillDict = {}
	for skill in user.skills:
		if (skill.skillUniqueName == eyeBeamSkillName):
			skillDict[eyeBeamSkillName] = skill
		elif (skill.skillUniqueName == superEyeBeamSkillName):
			skillDict[superEyeBeamSkillName] = skill
	
	if (turn == 1) and user.canUseSkill(skillDict[eyeBeamSkillName]):
		return skillDict[eyeBeamSkillName]
	
	if user.getHpRatio() <= 0.25 and user.canUseSkill(skillDict[superEyeBeamSkillName]):
		return skillDict[superEyeBeamSkillName]
	elif user.getHpRatio() <= 0.25 and user.canUseSkill(skillDict[eyeBeamSkillName]):
		return skillDict[eyeBeamSkillName]
	
	return user.getRandomSkill()
