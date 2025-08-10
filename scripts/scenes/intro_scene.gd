class_name IntroScene extends Node


# Called when the node enters the scene tree for the first time.
func _ready():
	$SceneTransition.visible = true
	$SceneTransition.get_node("AnimationPlayer").play("fade_out")
	await get_tree().create_timer(1.3).timeout
	$SceneTransition.get_node("AnimationPlayer").play("fade_in")
	await get_tree().create_timer(1.3).timeout
	$MondhaseLogo.visible = false
	$AJD.visible = true
	$SceneTransition.get_node("AnimationPlayer").play("fade_out")
	await get_tree().create_timer(1.3).timeout
	$SceneTransition.get_node("AnimationPlayer").play("fade_in")
	await get_tree().create_timer(1.3).timeout
	SceneManager.goto_scene_type(SceneManager.SceneType.Title)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	pass
