class_name CharacterSpriteManager extends Node2D

#signals 
signal targetButtonPressed
signal targetPanelHovering(flag : bool)

@export var animations = {
	CharacterBase.AnimationState.Idle : "idle",
	CharacterBase.AnimationState.Attack : "attack",
	CharacterBase.AnimationState.Hurt : "hurt",
	CharacterBase.AnimationState.KO : "ko",
	CharacterBase.AnimationState.Win : "win",
	CharacterBase.AnimationState.Special : "special",
	CharacterBase.AnimationState.Super : "super",
	CharacterBase.AnimationState.Civilian : "civilian",
	CharacterBase.AnimationState.Portrait : "portrait",
}
@export var startAnimationType : CharacterBase.AnimationState = CharacterBase.AnimationState.Idle
@export var startingPosition : Vector2 = Vector2(0,0)

#func setPosition(newPosition : Vector2):
#	position = newPosition
#
#func getPosition():
#	return position
	
func setupTargetButton():
	if get_node_or_null("TargetButton"):
		$TargetButton.position = $CharacterSprite.position
		$TargetButton.size = $CharacterSprite.get_rect().size

func toggleTargeting(activeFlag : bool):
	if get_node_or_null("TargetButton"):
		$TargetButton.disabled = !activeFlag
	if get_node_or_null("BattleUIPanel"):
		$BattleUIPanel.toggleTargeting(activeFlag)

func setAnimation(state : CharacterBase.AnimationState):
	$AnimationPlayer.stop()
	$AnimationPlayer.play(animations[state])

func queueAnimation(state : CharacterBase.AnimationState):
	$AnimationPlayer.queue(animations[state])
	
# Called when the node enters the scene tree for the first time.
func _ready():
	position = startingPosition
	setupTargetButton()
	setAnimation(startAnimationType)
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	pass

func _on_target_button_mouse_entered():
	if !$TargetButton.disabled:
		if get_node_or_null("BattleUIPanel"):
			$BattleUIPanel/TargetButton.texture_normal = $BattleUIPanel/TargetButton.texture_hover
		emit_signal("targetPanelHovering", true)
		#$BattleUIPanel/TargetButton.pressed = true

func _on_target_button_mouse_exited():
	if !$TargetButton.disabled:
		if get_node_or_null("BattleUIPanel"):
			$BattleUIPanel/TargetButton.texture_normal = null
		emit_signal("targetPanelHovering", false)


func _on_target_button_pressed():
	$BattleUIPanel/TargetButton.texture_normal = $BattleUIPanel/TargetButton.texture_pressed
	await get_tree().create_timer(0.1).timeout
	$BattleUIPanel/TargetButton.texture_normal = null
#	if !$TargetButton.disabled:
#		if get_node_or_null("BattleUIPanel"):
#			$BattleUIPanel/TargetButton.set_pressed_no_signal(true)
