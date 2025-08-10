class_name BattleUIPanel extends Node2D

signal targetButtonPressed
signal targetPanelHovering(hoveringFlag : bool)

func updateInfo(characterName : String, hpString : String, spString : String):
		$NameLabel.text = characterName	
		$HPNum.text = "[right]" + hpString + "[/right]"
		$SPNum.text = "[right]" + spString + "[/right]"

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	pass

func toggleTargeting(activeFlag : bool):
	$TargetButton.disabled = !activeFlag

func _on_target_button_pressed():
	#$TargetButton.release_focus()
	emit_signal("targetButtonPressed")

func _on_target_button_mouse_entered():
	if !$TargetButton.disabled:
		emit_signal("targetPanelHovering", true)

func _on_target_button_mouse_exited():
	if !$TargetButton.disabled:
		emit_signal("targetPanelHovering", false)
