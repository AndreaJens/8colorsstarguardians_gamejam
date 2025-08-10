class_name CharacterAnimation extends Node

@export var loop : bool = true
@export var nextAnimation : CharacterBase.AnimationState = CharacterBase.AnimationState.Idle
@export var sequence : Array[CharacterAnimationFrame]

var animationCounter = 0
var totalDuration = -1
var cellIdAtFrame = {}

func play():
	animationCounter = 0

func getDuration():
	return totalDuration

func update():
	animationCounter += 1
	var duration = getDuration()
	if (loop and duration > 0):
		animationCounter %= duration

func finished():
	return animationCounter >= getDuration()
	
func getCurrentCell():
	return cellIdAtFrame[animationCounter] 
# Called when the node enters the scene tree for the first time.
func _ready():
	totalDuration = 0
	var currentFrame = 0
	for frame in sequence:
		totalDuration += frame.duration
		for i in range(0, frame.duration):
			cellIdAtFrame[currentFrame] = frame.cellId
			currentFrame += 1			
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	pass
