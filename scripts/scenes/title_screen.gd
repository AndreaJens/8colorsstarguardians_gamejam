class_name TitleScreen extends Node

@export var menuDecisionSFX : AudioStream
@export var musicPlayer : AudioStreamPlayer
@export var soundPlayer : AudioStreamPlayer

var decisionTaken : bool = false

# Called when the node enters the scene tree for the first time.
func _ready():
	$SceneTransition.visible = true
	GlobalValues.loadSettings()
	var localValues = GlobalValues.duplicate()
	localValues.storyMode = true
	localValues.loadGameDataForTitleScreen()
	var monstersArray = {
		0 : [$Monsters/Kachukko],
		1 : [$Monsters/Buramba],
		2 : [$Monsters/Zawaspu],
		3 : [$Monsters/Nosferazzu],
		4 : [$Monsters/Pflanz],
		5 : [$Monsters/Becue],
		6 : [$Monsters/Dragato/DragatoL, $Monsters/Dragato/DragatoR],
		7 : [$Monsters/Crawbo],
	}
	for index in range(0, localValues.enemyDefeated.size()):
		if localValues.enemyDefeated[index]:
			if monstersArray.has(index):
				for monster in monstersArray[index]:
					monster.setAnimation(CharacterBase.AnimationState.KO)
	$SceneTransition.get_node("AnimationPlayer").play("fade_out")
		
func disableAllButtons():
	$UIAnchor/PlayButton.disabled = true
	$UIAnchor/LoadButton.disabled = true
	$UIAnchor/SettingsButton.disabled = true

func enablePlayButtons(showLoadButton):
	$UIAnchor/StoryButton.visible = false
	$UIAnchor/ArcadeButton.visible = false
	$UIAnchor/SettingsButton.visible = false
	$UIAnchor/PlayButton.visible = true
	$UIAnchor/LoadButton.visible = showLoadButton
	$UIAnchor/BackButton.visible = true

func disablePlayButtons():
	$UIAnchor/StoryButton.visible = true
	$UIAnchor/ArcadeButton.visible = true
	$UIAnchor/SettingsButton.visible = true
	$UIAnchor/PlayButton.visible = false
	$UIAnchor/LoadButton.visible = false
	$UIAnchor/BackButton.visible = false

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	musicPlayer.volume_db = GlobalValues.gameSettings.getMusicVolumeDb()
	soundPlayer.volume_db = GlobalValues.gameSettings.getSFXVolumeDb()
	pass

func _on_play_button_pressed():
	if !decisionTaken:
		decisionTaken = true
		playDecisionChime()
		playDecisionChime()
		$SceneTransition.visible = true
		$SceneTransition.get_node("AnimationPlayer").play("fade_in")
		await get_tree().create_timer(1.3).timeout
		if GlobalValues.storyMode:
			DirAccess.remove_absolute(GlobalValues.saveFileNameStory)
			GlobalValues.reloadCharacterNodes()
		else:
			DirAccess.remove_absolute(GlobalValues.saveFileNameArcade)
			GlobalValues.reloadCharacterNodes()
		GlobalValues.reset()
		if GlobalValues.storyMode:
			DirAccess.remove_absolute(GlobalValues.saveFileNameStory)
			GlobalValues.currentBossIndex = -2
			GlobalValues.processPostBattleVictory = true
			GlobalValues.hasToSaveGame = true
		GlobalValues.saveGameData()
		SceneManager.goto_scene_type(SceneManager.SceneType.EnemySelection)


func _on_load_button_pressed():
	if !decisionTaken:
		decisionTaken = true
		playDecisionChime()
		$SceneTransition.visible = true
		$SceneTransition.get_node("AnimationPlayer").play("fade_in")
		await get_tree().create_timer(1.3).timeout
		GlobalValues.loadGameData()
		SceneManager.goto_scene_type(SceneManager.SceneType.EnemySelection)
	
func _on_credits_button_pressed():
	playDecisionChime()
	pass

func playDecisionChime():
	soundPlayer.stream = menuDecisionSFX
	soundPlayer.play()


func _on_story_button_pressed():
	playDecisionChime()
	GlobalValues.storyMode = true
	if FileAccess.file_exists(GlobalValues.saveFileNameStory):
		$UIAnchor/PlayButton.text = "RESTART"
		$UIAnchor/PlayButton.position.y = 114
		$UIAnchor/LoadButton.position.y = 36
		$UIAnchor/BackButton.position.y = 192
		enablePlayButtons(true)
	else:
		$UIAnchor/PlayButton.text = "NEW GAME"
		$UIAnchor/BackButton.position.y = 150
		$UIAnchor/PlayButton.position.y = 72
		enablePlayButtons(false)


func _on_arcade_button_pressed():
	playDecisionChime()
	GlobalValues.storyMode = false
	if FileAccess.file_exists(GlobalValues.saveFileNameArcade):
		$UIAnchor/PlayButton.text = "RESTART"
		$UIAnchor/PlayButton.position.y = 114
		$UIAnchor/LoadButton.position.y = 36
		$UIAnchor/BackButton.position.y = 192
		enablePlayButtons(true)
	else:
		$UIAnchor/PlayButton.text = "NEW GAME"
		$UIAnchor/BackButton.position.y = 150
		$UIAnchor/PlayButton.position.y = 72
		enablePlayButtons(false)

func _on_settings_button_pressed():
	playDecisionChime()
	$settingsMenu.visible = true


func _on_back_button_pressed():
	playDecisionChime()
	disablePlayButtons()


func _on_settings_menu_back_to_menu():
	playDecisionChime()
	GlobalValues.saveSettings()
	$settingsMenu.visible = false
	pass # Replace with function body.
