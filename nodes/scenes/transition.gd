extends Node2D
@export var baseColor : Color = Color(0, 0, 0, 1)
@export var size : Vector2 = Vector2(960,540)
@export var shaderMaterial : ShaderMaterial


# Called when the node enters the scene tree for the first time.
func _ready():
	if shaderMaterial != null:
		$ColorRect.material = shaderMaterial
	$ColorRect.material.set_shader_parameter("color", baseColor)
	$ColorRect.size = size


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
#	if shaderMaterial != null:
#		$ColorRect.material = shaderMaterial
#	$ColorRect.material.set_shader_parameter("color", baseColor)
#	$ColorRect.size = size
	pass
