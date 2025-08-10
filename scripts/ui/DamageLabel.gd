class_name DamageLabel extends Node2D

signal animationFinished
# Called when the node enters the scene tree for the first time.
func _ready():
	visible = false

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	pass

func showHpDamage(damageValue : int, superEffective : bool = false):
	visible = true
	if damageValue >= 0:
		if superEffective:
			#$AnchorNode/Label.text = "[center][color=#ffff00]" + str(damageValue) + "![/color][/center]"
			$AnchorNode/Label.text = "[center]" + str(damageValue) + "![/center]"
		else:
			$AnchorNode/Label.text = "[center]" + str(damageValue) + "[/center]"
	else:
		$AnchorNode/Label.text = "[center][color=#00ff00]" + str(abs(damageValue)) + "[/color][/center]"
	$AnchorNode/LabelAnimator.stop()
	$AnchorNode/LabelAnimator.play("damage")

func showSpDamage(damageValue : int):
	visible = true
	if damageValue >= 0:
		$AnchorNode/Label.text = "[center][color=#ff00ff]" + str(damageValue) + "[/color][/center]"
	else:
		$AnchorNode/Label.text = "[center][color=#00ffff]" + str(abs(damageValue)) + "[/color][/center]"
	$AnchorNode/LabelAnimator.play("damage")
	
func showText(text : String):
	visible = true
	$AnchorNode/Label.text = "[center]" + text + "[/center]"
	$AnchorNode/LabelAnimator.play("damage")

func _on_label_animator_animation_finished(_anim_name):
	visible = false
	emit_signal("animationFinished")
