extends Node

const saveFileNameStory : String = "user://savedata.cfg"
const saveFileNameArcade : String = "user://savedataArcade.cfg"
var enemyDefeated : Array[int] = [false,false,false,false,false,false,false,false,false]
var bossMessagesShown : Array[int] = [false,false,false,false,false,false,false,false,false]
var awardSkills : bool = false
var numberOfGameOvers : int = 0
var totalNumberOfTurns : int = 0
var totalNumberOfTurnsBeforeFinalBoss : int = 0
var currentBossIndex : int = -1
var hasToSaveGame : bool = false
var hasToShowLastBoss : bool = false
var processPostBattleDefeat : bool = false
var processPostBattleVictory : bool = false
var gameDatabase : Database = Database.new()
var gameSettings : Settings = Settings.new()
var playableCharacters : Dictionary = {}
var partyMembers = []
var nonPartyMembers = []
var rng = RandomNumberGenerator.new()
var maxNumberOfTurnsBeforeLastBoss = 120
var storyMode : bool = true
var defaultCharacterOrder : Array[String] = []

# Called when the node enters the scene tree for the first time.
func _ready():
	gameDatabase.initialize()
	rng.randomize()
	loadSettings()
	createCharacterNodes()
	pass # Replace with function body.

func reset():
	partyMembers.clear()
	nonPartyMembers.clear()
	for characterName in defaultCharacterOrder:
		if partyMembers.size() < gameDatabase.maxPartyMemberSize:
			partyMembers.push_back(characterName)
		else:
			nonPartyMembers.push_back(characterName)
	numberOfGameOvers = 0
	totalNumberOfTurns = 0
	totalNumberOfTurnsBeforeFinalBoss = 0
	currentBossIndex = -1
	awardSkills = false
	hasToSaveGame = false
	processPostBattleDefeat = false
	processPostBattleVictory = false
	maxNumberOfTurnsBeforeLastBoss = 120
	hasToShowLastBoss = false
	for i in range(0,enemyDefeated.size()):
		enemyDefeated[i] = false
	for i in range(0,bossMessagesShown.size()):
		bossMessagesShown[i] = false
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	pass
	
#func _exit_tree():
#	#rng.queue_free()
#	gameDatabase.clean()
#	gameDatabase.queue_free()
#	gameSettings.queue_free()
#	for character in playableCharacters.values():
#		character.queue_free()
#	playableCharacters.clear()
	#queue_free()

func saveSettings():
	# Create new ConfigFile object.
	gameSettings.saveToFile("settings")

func loadSettings():
	# Create new ConfigFile object.
	gameSettings.loadFromFile("settings")
	
func saveGameData():
	var config = ConfigFile.new()
	# Store some values.
	config.set_value("Global", "rngSeed", rng.seed)
	config.set_value("Global", "rngState", rng.state)
	config.set_value("Global", "numOfGameOvers", numberOfGameOvers)
	config.set_value("Global", "storyMode", storyMode)
	config.set_value("Global", "totalNumberOfTurns", totalNumberOfTurns)
	config.set_value("Global", "totalNumberOfTurnsBeforeFinalBoss", totalNumberOfTurnsBeforeFinalBoss)
	config.set_value("Global", "hasToShowLastBoss", hasToShowLastBoss)
	config.set_value("Global", "processPostBattleDefeat", processPostBattleDefeat)
	config.set_value("Global", "processPostBattleVictory", processPostBattleVictory)
	config.set_value("Global", "awardSkills", awardSkills)
	config.set_value("Global", "hasToSaveGame", hasToSaveGame)
	config.set_value("Global", "currentBossIndex", currentBossIndex)
	for i in range(0,enemyDefeated.size()):
		config.set_value("Global", "bossBeaten" + str(i), enemyDefeated[i])
	for i in range(0,bossMessagesShown.size()):
		config.set_value("Global", "bossMessagesShown" + str(i), bossMessagesShown[i])
	var index = 0
	for characterName in partyMembers:
		config.set_value("Player Party", "character" + str(index), characterName)
		index += 1
	index = 0
	for characterName in nonPartyMembers:
		config.set_value("Reserve Party", "character" + str(index), characterName)
		index += 1
	index = 0
	for character in playableCharacters.values():
		config.set_value(character.characterUniqueName, "isCharacter", true)
		var dict = character.serialize()
		for key in dict:
			config.set_value(character.characterUniqueName, key, dict[key])
#	config.set_value("Settings", "baseMusicVolumeDb", baseMusicVolumeDb)
#	config.set_value("Settings", "sfxVolume", sfxVolume)
#	config.set_value("Settings", "baseSfxVolumeDb", baseSfxVolumeDb)
	# Save it to a file (overwrite if already exists).
	if GlobalValues.storyMode:
		config.save(saveFileNameStory)
	else:
		config.save(saveFileNameArcade)

func loadGameDataForTitleScreen():
	var config = ConfigFile.new()
	# Load data from a file.
	var saveFileName : String = saveFileNameStory		
	var err = config.load(saveFileName)
	# If the file didn't load, ignore it.
	if err != OK:
		return
	numberOfGameOvers = config.get_value("Global", "numOfGameOvers", 0)
	totalNumberOfTurns = config.get_value("Global", "totalNumberOfTurns", 0)
	totalNumberOfTurnsBeforeFinalBoss = config.get_value("Global", "totalNumberOfTurnsBeforeFinalBoss", 0)
	for i in range(0,enemyDefeated.size()):
		enemyDefeated[i] = config.get_value("Global", "bossBeaten" + str(i), 0)

func loadGameData():
	var config = ConfigFile.new()
	# Load data from a file.
	var saveFileName : String = ""
	if GlobalValues.storyMode:
		saveFileName = saveFileNameStory
	else:
		saveFileName = saveFileNameArcade
		
	var err = config.load(saveFileName)
	# If the file didn't load, ignore it.
	if err != OK:
		return
	# Iterate over all sections.
	if gameSettings.fixRngSeed:
		rng.seed = config.get_value("Global", "rngSeed", rng.seed)
		rng.state = config.get_value("Global", "rngState", rng.state)
	numberOfGameOvers = config.get_value("Global", "numOfGameOvers", 0)
	storyMode = config.get_value("Global", "storyMode", true)
	totalNumberOfTurns = config.get_value("Global", "totalNumberOfTurns", 0)
	totalNumberOfTurnsBeforeFinalBoss = config.get_value("Global", "totalNumberOfTurnsBeforeFinalBoss", 0)
	hasToShowLastBoss = config.get_value("Global", "hasToShowLastBoss", false)
	processPostBattleDefeat = config.get_value("Global", "processPostBattleDefeat", false)
	processPostBattleVictory = config.get_value("Global", "processPostBattleVictory", false)
	currentBossIndex = config.get_value("Global", "currentBossIndex", 0)
	hasToSaveGame = config.get_value("Global", "hasToSaveGame", false)
	awardSkills = config.get_value("Global", "awardSkills", false)
	for i in range(0,enemyDefeated.size()):
		enemyDefeated[i] = config.get_value("Global", "bossBeaten" + str(i), 0)
	for i in range(0,bossMessagesShown.size()):
		bossMessagesShown[i] = config.get_value("Global", "bossMessagesShown" + str(i), 0)
	partyMembers.clear()
	for key in config.get_section_keys("Player Party"):
		partyMembers.push_back(config.get_value("Player Party", key))
	nonPartyMembers.clear()
	for key in config.get_section_keys("Reserve Party"):
		nonPartyMembers.push_back(config.get_value("Reserve Party", key))
	for section in config.get_sections():
		var dict : Dictionary = {}
		if config.get_value(section, "isCharacter", false):
			for key in config.get_section_keys(section):
				dict[key] = config.get_value(section, key)
		if !dict.is_empty():
			playableCharacters[section].deserialize(dict)
		
	
func createCharacterNodes():
	defaultCharacterOrder.clear()
	for path in gameDatabase.characterResources:
		var character = ResourceLoader.load(path)
		var charInstance = character.instantiate()
		playableCharacters[charInstance.characterUniqueName] = charInstance
		defaultCharacterOrder.push_back(charInstance.characterUniqueName)
		if partyMembers.size() < gameDatabase.maxPartyMemberSize:
			partyMembers.push_back(charInstance.characterUniqueName)
		else:
			nonPartyMembers.push_back(charInstance.characterUniqueName)

func reloadCharacterNodes():
	defaultCharacterOrder.clear()
	for character in playableCharacters.values():
		character.queue_free()
	playableCharacters.clear()
	createCharacterNodes()
		
