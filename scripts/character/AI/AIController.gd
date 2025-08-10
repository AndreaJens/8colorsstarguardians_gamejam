class_name AIController extends Resource

func selectSkill(user : CharacterBase, _turn : int, _friendlyParty : Party, _opponentParty : Party):
	return user.getRandomSkill()
