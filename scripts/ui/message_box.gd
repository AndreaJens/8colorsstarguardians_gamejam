class_name MessageBox extends Node2D

@export_category("Components")
@export var nameField : RichTextLabel
@export var textField : RichTextLabel
@export var textAdvanceButton : TextureButton
@export var fullScreenClickButton : TextureButton
@export var portraitSprite : Sprite2D
@export var hasPortrait : bool = true
@export_category("Letter-by-Letter mode")
@export var letterByLetter : bool = false
@export var charactersPerSecond : int = 60
@export_category("Logic")
@export var showNextButton : bool = false
@export var useFullScreenClickButton : bool = false
@export_category("Audio")
@export var audioPlayer : AudioStreamPlayer
@export var letterByLetterSound : AudioStream
@export var clickSound : AudioStream
@export var playLetterByLetterSound : bool = false
#@export var letterByLetterSoundFrequency : int = 5

var currentText : String = ""
var currentLetterByLetterText : String = ""
var letterByLetterIndex : int = 0
var textFullyDisplayed : bool = false
var currentName : String = ""
var timeCounter : float = 0

var fullStopCharacters : Array[String] = [
	".",
	":",
	"?",
	"!",
	")"
]

var noStopCharacters : Array[String] = [
	"_",
	"(",
	")"
]

var halfStopCharacters : Array[String] = [
	",",
	";"
]

signal letterByLetterDisplayed
signal advanceTextClicked

# Called when the node enters the scene tree for the first time.
func _ready():
	if !hasPortrait:
		hidePortrait()
	textField.text = ""
	nameField.text = ""
	textFullyDisplayed = false
	updateFullScreenClickButton()
	audioPlayer.volume_db = GlobalValues.gameSettings.getSFXVolumeDb()
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	updateFullScreenClickButton()
	audioPlayer.volume_db = GlobalValues.gameSettings.getSFXVolumeDb()
	if letterByLetter:
		if letterByLetterIndex >= currentText.length() or textFullyDisplayed:
			textField.text = currentText
		else:
			var timeForACharacter = 1.0 / charactersPerSecond
			timeCounter += delta
			while (timeCounter >= timeForACharacter):
				timeCounter -= timeForACharacter
				textField.text = currentLetterByLetterText
				var character = currentText.substr(letterByLetterIndex, 1)
				var nextCharacter = currentText.substr(letterByLetterIndex + 1, 1)
				if character == "[":
					while character != "]" and letterByLetterIndex < currentText.length():
						letterByLetterIndex += 1
						character = currentText.substr(letterByLetterIndex, 1)
				elif character == "." and nextCharacter == ".":
					timeCounter -= 3 * timeForACharacter
				elif fullStopCharacters.has(character) and (
					!fullStopCharacters.has(nextCharacter) and
					!noStopCharacters.has(nextCharacter)):
					timeCounter -= 6 * timeForACharacter
				elif halfStopCharacters.has(character):
					timeCounter -= 2 * timeForACharacter
				letterByLetterIndex += 1
				currentLetterByLetterText = currentText.left(letterByLetterIndex)
				textField.text = currentLetterByLetterText
				if playLetterByLetterSound:
					audioPlayer.stop()
					audioPlayer.stream = letterByLetterSound
					audioPlayer.play()
				if letterByLetterIndex >= currentText.length():
					textFullyDisplayed = true
					emit_signal("letterByLetterDisplayed")

func getSize():
	return $BoxContainer.size

func updateFullScreenClickButton():
	var projectResolution = Vector2(
		ProjectSettings.get_setting("display/window/size/viewport_width"),
		ProjectSettings.get_setting("display/window/size/viewport_height"))
	fullScreenClickButton.visible = useFullScreenClickButton
	fullScreenClickButton.disabled = !useFullScreenClickButton
	fullScreenClickButton.set_global_position(Vector2(0,0))
	fullScreenClickButton.size = projectResolution

func hidePortrait():
	if portraitSprite.visible:
		portraitSprite.visible = false
		nameField.position.x -= 128
		textField.position.x -= 128
		textField.size.x += 128
	
func showPortrait():
	if !portraitSprite.visible:
		portraitSprite.visible = false
		nameField.position.x += 128
		textField.position.x += 128
		textField.size.x -= 128
		
func setPortraitTexture(newTextureFileName : String, makePortraitVisible : bool = true):
	if newTextureFileName.is_empty():
		hidePortrait()
	else:
		var resFileName = "res://sprites/portraits/" + newTextureFileName + ".png"
		portraitSprite.texture = ResourceLoader.load(resFileName)
		if makePortraitVisible:
			showPortrait()
	
func setSpeakerName(newName : String, color : String):
	if newName.is_empty():
		nameField.text = ""
	else:
		nameField.text = "[color=" + color + "][" + newName + "][/color]"
	
func setText(newText : String):
	textFullyDisplayed = false
	currentText = newText.c_unescape()
	currentLetterByLetterText = ""
	letterByLetterIndex = 0
	if !letterByLetter:
		textField.text = currentText
		textFullyDisplayed = true
	else:
		textField.text = ""


func _on_text_advance_button_pressed():
	if !textFullyDisplayed:
		audioPlayer.stop()
		audioPlayer.stream = letterByLetterSound
		audioPlayer.play()
		letterByLetterIndex = currentText.length()
		textField.text = currentText
		textFullyDisplayed = true
	else:
		audioPlayer.stop()
		audioPlayer.stream = clickSound
		audioPlayer.play()
		emit_signal("advanceTextClicked")
