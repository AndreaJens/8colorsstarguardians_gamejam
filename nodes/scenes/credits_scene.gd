class_name Credits extends Node2D

@export var viewportSize : Vector2 = Vector2(640, 128)
@export var actorPositionCenter : Vector2 = Vector2(480, 420)
@export var messageList : MessageList
@export var waitingTimeBetweenMessagesSeconds : float = 1.5
var timeCounter = 0 
var credits = null
var creditsIndex = -1
var stopProcessing = false

signal credits_processed

# Called when the node enters the scene tree for the first time.
func _ready():
	var members = [
		$Characters/SentaiRed,
		$Characters/SentaiGreen,
		$Characters/SentaiYellow,
		$Characters/SentaiBlue,
		$Characters/SentaiMagenta,
	]
	var actorPositionOffset = Vector2(viewportSize.x / (members.size() - 1), 0.)
	var actorPositionStart = actorPositionCenter + Vector2(- viewportSize.x / 2, 0.0)
	var memberIndex = 0
	for member in members:
		var newPosition = actorPositionStart + memberIndex * actorPositionOffset
		member.setScreenPosition(newPosition)
		memberIndex += 1
	credits = messageList.credits.duplicate()

func reset():
	timeCounter = 0
	creditsIndex = -1
	stopProcessing = false
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if self.visible and !stopProcessing:
		timeCounter += delta
		if timeCounter >= waitingTimeBetweenMessagesSeconds:
			timeCounter = 0
			creditsIndex += 1
			if creditsIndex >= credits.size():
				$CreditsLabel.text = ""
				stopProcessing = true
				emit_signal("credits_processed")
			else:
				$CreditsLabel.text = "[center]" + credits[creditsIndex] + "[/center]"
