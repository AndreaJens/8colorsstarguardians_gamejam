class_name SettingsMenu extends Control

@export var musicVolumeScale : Control
@export var sfxVolumeScale : Control
@export var rngSeedScale : Control
var musicVolumeButtons : Array[Button]= []
var sfxVolumeButtons : Array[Button]= []
var rngSeedButtons : Array[Button]= []

signal back_to_menu
signal emit_chime
# Called when the node enters the scene tree for the first time.
func _ready():
	for child in musicVolumeScale.get_children():
		if child is Button:
			musicVolumeButtons.push_back(child)
	for child in sfxVolumeScale.get_children():
		if child is Button:
			sfxVolumeButtons.push_back(child)
	for child in rngSeedScale.get_children():
		if child is Button:
			rngSeedButtons.push_back(child)
	for i in range(0, musicVolumeButtons.size()):
		musicVolumeButtons[i].connect("button_clicked", _on_music_scale_button_clicked)
	for i in range(0, sfxVolumeButtons.size()):
		sfxVolumeButtons[i].connect("button_clicked", _on_sfx_scale_button_clicked)
	for i in range(0, rngSeedButtons.size()):
		rngSeedButtons[i].connect("button_clicked", _on_rng_button_clicked)
	updateButtons()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	if !visible:
		updateButtons()


func _on_music_scale_button_clicked(value):
	GlobalValues.gameSettings.musicVolume = value
	emit_signal("emit_chime")
	updateButtons()

func _on_sfx_scale_button_clicked(value):
	GlobalValues.gameSettings.sfxVolume = value
	emit_signal("emit_chime")
	updateButtons()

func _on_rng_button_clicked(value):
	GlobalValues.gameSettings.fixRngSeed = value
	emit_signal("emit_chime")
	updateButtons()

func updateButtons():
	for i in range(0, musicVolumeButtons.size()):
		if GlobalValues.gameSettings.musicVolume == i:
			musicVolumeButtons[i].button_pressed = true
		else:
			musicVolumeButtons[i].button_pressed = false
	for i in range(0, sfxVolumeButtons.size()):
		if GlobalValues.gameSettings.sfxVolume == i:
			sfxVolumeButtons[i].button_pressed = true
		else:
			sfxVolumeButtons[i].button_pressed = false
	rngSeedButtons[0].button_pressed = !GlobalValues.gameSettings.fixRngSeed
	rngSeedButtons[1].button_pressed = GlobalValues.gameSettings.fixRngSeed
			
func _on_back_to_menu_pressed():
	emit_signal("back_to_menu")
