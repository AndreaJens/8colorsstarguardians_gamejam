extends Node2D

@export var fontSize : int = 45
@export var text : String = "Test"
@export var size : Vector2 = Vector2(192,72)

var oldFontSize = fontSize
var oldText = text
var oldSize = size

signal pressed
signal mouse_entered
signal mouse_exited

# Called when the node enters the scene tree for the first time.
func _ready():
	$Container.size = size
	$Container.position = -size/2
	$Container/Label.add_theme_font_size_override("font_size", fontSize)
	$Container/Label.text = text


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	if text != oldText:
		$Container/Label.text = text
		oldText = text
	if fontSize != oldFontSize:
		$Container/Label.add_theme_font_size_override("font_size", fontSize)
		oldFontSize = fontSize
	if size != oldSize:
		$Container.size = size
		$Container.position = -size/2
		oldSize = size

func _on_button_pressed():
	emit_signal("pressed")
	
func _on_button_mouse_entered():
	emit_signal("mouse_entered")

func _on_button_mouse_exited():
	emit_signal("mouse_exited")
