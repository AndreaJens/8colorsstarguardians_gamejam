class_name Skill extends Resource

@export var skillName : String
@export var skillUniqueName : String
@export var skillDescription: String
@export var elements : Array[Database.Element] = []
@export var statusEffects : Array[StatusEffect] = []
@export var removesStatusEffects : Array[Database.Status] = []
@export var spCost : int = 0
@export var hpCost : int = 0
@export var damage : int = 0
@export var atkRatio : float = 1.0
@export var spcRatio : float = 0.0
@export var defRatio : float = 0.0
@export var randomVariance : float = 0.1
@export var accuracy : int = 100
@export var speed : int = 0
@export var targetType : Database.TargetType = Database.TargetType.None
@export var damageType : Database.DamageType = Database.DamageType.None
@export var userAnimationId : int = 0
@export var targetAnimationId : int = 0
@export var skillCastAnimation : CharacterBase.AnimationState = CharacterBase.AnimationState.Attack
@export var targetAllyFirst : bool = false
@export var targetDeadBattlers : bool = false
@export var fractionVampirizedDamage : float = 0.0
@export var repetitionTimes : int = 1
@export var durationSeconds : float = 1.0
@export var waitTimeAfterExecutionSeconds : float = 1.0

func isPhysical():
	return elements.has(Database.Element.Physical)

func canDealDamage():
	return (canDamageHp() or canDamageSp()) and (damage != 0 or atkRatio != 0 or spcRatio != 0)

func canDamageHp():
	return damageType == Database.DamageType.Both or damageType == Database.DamageType.Hp

func canDamageSp():
	return damageType == Database.DamageType.Both or damageType == Database.DamageType.Sp

func canApplyStatus():
	return !statusEffects.is_empty()
	
func canRemoveStatus():
	return !removesStatusEffects.is_empty()

