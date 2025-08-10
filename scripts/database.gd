class_name Database extends Node

enum Element {None, Physical, Fire, Acid, Cold, Water, Electric, Light, Dark, Energy}
enum Status {None, Death, Poison, Blind, Freeze, Stun, PowerUpDef, PowerDownDef, PowerUpAtk, PowerDownAtk}
enum TargetType {None, Self, Single, Random, AllEnemies, AllAllies, All}
enum DamageType {None, Hp, Sp, Both}
enum RestrictionType {None, OnlyPhysical, NoPhysical, NoSkills}

# ui
enum Alignment {Left, Right, Center}

const Elements : Array[Element] = [
	Element.None,
	Element.Physical,
	Element.Fire,
	Element.Acid,
	Element.Cold,
	Element.Water,
	Element.Electric,
	Element.Light,
	Element.Dark,
	Element.Energy,
]

const Statuses : Array[Status] = [
	Status.None,
	Status.Death,
	Status.Poison,
	Status.Blind,
	Status.Freeze,
	Status.Stun,
	Status.PowerUpDef,
	Status.PowerDownDef,
	Status.PowerUpAtk,
	Status.PowerDownAtk
]

const ElementNames = {
	Element.None : "None",
	Element.Physical : "Physical",
	Element.Fire : "Fire",
	Element.Acid : "Acid",
	Element.Cold : "Cold",
	Element.Water : "Water",
	Element.Electric : "Electric",
	Element.Light : "Light",
	Element.Dark : "Dark",
	Element.Energy : "Energy"
}

const statusCycleTimeMs : int = 2000

const maxPartyMemberSize = 3

const characterResources = [
	"res://nodes/characters/sentaiRed.tscn", 
	"res://nodes/characters/sentaiGreen.tscn",
	"res://nodes/characters/sentaiYellow.tscn",
	"res://nodes/characters/sentaiBlue.tscn",
	"res://nodes/characters/sentaiMagenta.tscn",
	]

const bossPartyPlacementY = {
	1 : 313,
	3 : 300,
	6 : 340
}

const bossPartyCustomPositions = {
	6 : [Vector2(0,0), Vector2(0,0)],
	9 : [Vector2(-184, -64), Vector2(184,-64), Vector2(0,0),]
}

const skillsUnlocked = {
	0 : [["SentaiMagenta", "ReverseFortune"]],
	1 : [["SentaiBlue", "BubbleShield"]],
	2 : [["SentaiMagenta", "Purge"]],
	3 : [["SentaiRed", "SearingCrush"]],
	4 : [["SentaiYellow", "FaradayCage"]],
	5 : [["SentaiGreen", "Sharpen"]],
	6 : [["SentaiRed", "EnergizeParty"], ["SentaiYellow", "EnergizeParty"]],
	7 : [["SentaiGreen", "EnergyEngine"], ["SentaiBlue", "EnergyEngineMinus"]],
}

const bossPartyBackgroundTexture = {
	0 : "res://sprites/background_streets.png",
	1 : "res://sprites/backgroundPier.png",
	2 : "res://sprites/background_helipadB.png",
	3 : "res://sprites/backgroundGraveyard.png",
	4 : "res://sprites/background_grove.png",
	5 : "res://sprites/background_factory.png",
	6 : "res://sprites/background_bridge.png",
	7 : "res://sprites/background_beach.png",
	8 : "res://sprites/background_crater.png"
}

const bosses = {
	0 : ["res://nodes/monsters/kachukko.tscn"],
	1 : ["res://nodes/monsters/buramba.tscn"],
	2 : ["res://nodes/monsters/zawaspu.tscn"],
	3 : ["res://nodes/monsters/nosferazzu.tscn"],
	4 : ["res://nodes/monsters/pflanz.tscn"],
	5 : ["res://nodes/monsters/becue.tscn"],
	6 : ["res://nodes/monsters/dragatoL.tscn", "res://nodes/monsters/dragatoR.tscn"],
	7 : ["res://nodes/monsters/crawbo.tscn"],
	10 : ["res://nodes/monsters/miriann.tscn"],
	9 : ["res://nodes/monsters/optionL.tscn", 
		"res://nodes/monsters/optionR.tscn",
		"res://nodes/monsters/barion.tscn" ],
	8 : ["res://nodes/monsters/barion.tscn" ],
}

var skills = {}
var statusEffects = {}

func clean():
#	for skill in skills.values():
#		skill.queue_free()
	skills.clear()
#	for status in statusEffects.values():
#		status.queue_free()
	statusEffects.clear()

func loadSkills():
	var skillsRootPath : String = "res://nodes/skills/"
	var skillResources = DirAccess.get_files_at(skillsRootPath)
	for skillPathRaw in skillResources:
		var skillPath = skillPathRaw.replace(".remap","")
		#print(skillPath)
		var skillRes = ResourceLoader.load(skillsRootPath + skillPath)
		skills[skillRes.skillUniqueName] = skillRes

func loadStatusEffects():
	var stateRootPath : String = "res://nodes/status/"
	var statusResources = DirAccess.get_files_at(stateRootPath)
	for statusEffectPathRaw in statusResources:
		var statusEffectPath = statusEffectPathRaw.replace(".remap","")
		#print(statusEffectPath)
		var statusRes = ResourceLoader.load(stateRootPath + statusEffectPath)
		statusEffects[statusRes.uniqueName] = statusRes

func getElementName(elementId):
	if ElementNames.has(elementId):
		return ElementNames[elementId]
	else:
		return "Unknown"

func initialize():
	loadSkills()
	loadStatusEffects()
# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	pass
