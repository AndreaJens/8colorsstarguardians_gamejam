class_name CharacterSprite extends Sprite2D

@export var animations = {
	CharacterBase.AnimationState.Idle : null,
	CharacterBase.AnimationState.Attack : null,
	CharacterBase.AnimationState.Hurt : null,
	CharacterBase.AnimationState.Special : null,
	CharacterBase.AnimationState.Win : null,
	CharacterBase.AnimationState.KO : null,
	CharacterBase.AnimationState.Civilian : null,
	CharacterBase.AnimationState.Portrait : null,
}
# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	pass
