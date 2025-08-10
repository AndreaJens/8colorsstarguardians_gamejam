class_name StatusEffect extends Resource

@export var effectName : String
@export var shortName : String
@export var uniqueName : String
@export var type : Database.Status = Database.Status.None
@export var turnCount : int = -1

@export var restriction : Database.RestrictionType = Database.RestrictionType.None

@export var atkModifier : float = 1.0
@export var defModifier : float = 1.0
@export var spcModifier : float = 1.0
@export var spdModifier : float = 1.0
@export var accModifier : float = 1.0
@export var evaModifier : float = 1.0

@export var hpDamagePerTick : int = 0
@export var hpDamagePerTickPercent : int = 0
@export var spDamagePerTick : int = 0
@export var spDamagePerTickPercent : int = 0
@export var negativeStatus : bool = true
@export var removeAfterBattle : bool = false

@export var elementDefModifier = {
	Database.Element.None : 1.0,
	Database.Element.Physical : 1.0,
	Database.Element.Fire : 1.0,
	Database.Element.Acid : 1.0,
	Database.Element.Cold : 1.0,
	Database.Element.Water : 1.0,
	Database.Element.Electric : 1.0,
	Database.Element.Light : 1.0,
	Database.Element.Dark : 1.0,
	Database.Element.Energy : 1.0,
}

@export var statusDefModifier = {
	Database.Status.None: 0.0,
	Database.Status.Death: 0.0,
	Database.Status.Poison: 0.0,
	Database.Status.Blind: 0.0,
	Database.Status.Freeze: 0.0,
	Database.Status.Stun: 0.0,
	Database.Status.PowerUpDef: 0.0,
	Database.Status.PowerDownDef: 0.0,
	Database.Status.PowerUpAtk: 0.0,
	Database.Status.PowerDownAtk: 0.0,
}

func canExpire():
	return turnCount >= 0

func expired():
	return turnCount == 0
	
func tickDown():
	if (canExpire()):
		turnCount -= 1
