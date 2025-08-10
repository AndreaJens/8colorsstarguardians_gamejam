class_name Message extends Resource

@export var speaker : String 
@export var speakerColor : String 
@export var text : String 
@export var portrait : String 

func _init(newSpeaker = "", newSpeakerColor = "#ffffff", newPortrait = "", newText = ""):
	speaker = newSpeaker
	portrait = newPortrait
	speakerColor = newSpeakerColor
	text = newText
