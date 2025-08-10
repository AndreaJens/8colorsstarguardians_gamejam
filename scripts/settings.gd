class_name Settings extends Node

@export var musicVolume : int = 2
@export var sfxVolume : int = 2
@export var baseMusicVolumeDb : int = -40
@export var baseSfxVolumeDb : int = -40
@export var fixRngSeed : bool = false
@export var storyComplete : bool = false

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	pass

func saveToFile(filename : String):
	var config = ConfigFile.new()
	# Store some values.
	config.set_value("Settings", "musicVolume", musicVolume)
	config.set_value("Settings", "baseMusicVolumeDb", baseMusicVolumeDb)
	config.set_value("Settings", "sfxVolume", sfxVolume)
	config.set_value("Settings", "baseSfxVolumeDb", baseSfxVolumeDb)
	config.set_value("Settings", "fixRngSeed", fixRngSeed)
	config.set_value("Story", "storyComplete", storyComplete)
	# Save it to a file (overwrite if already exists).
	config.save("user://" + filename + ".cfg")

func loadFromFile(filename : String):
	var config = ConfigFile.new()
	# Store some values.
	# Load data from a file.
	var err = config.load("user://" + filename + ".cfg")

	# If the file didn't load because it didn't exist, save it instead
	if err != OK:
		saveToFile(filename)
		return
	# Iterate over all sections.
	musicVolume = config.get_value("Settings", "musicVolume", 2)
	baseMusicVolumeDb = config.get_value("Settings", "baseMusicVolumeDb", -40)
	sfxVolume = config.get_value("Settings", "sfxVolume", 2)
	baseSfxVolumeDb = config.get_value("Settings", "baseSfxVolumeDb", -40)
	fixRngSeed = config.get_value("Settings", "fixRngSeed", false)
	storyComplete = config.get_value("Story", "storyComplete", false)

func getSFXVolumeDb():
	return baseSfxVolumeDb * (4 - sfxVolume) / 4.0

func getMusicVolumeDb():
	return baseMusicVolumeDb * (4 - musicVolume) / 4.0
