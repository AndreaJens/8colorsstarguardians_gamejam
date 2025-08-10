class_name SkillButton extends TextureButton

@export var index : int = -1

signal skillSelected(index : int)
signal skillHovered(index : int)
signal skillNotHovered

# Called when the node enters the scene tree for the first time.
func _ready():
	connect("pressed", _on_pressed)
	connect("mouse_entered", _on_mouse_entered)
	connect("mouse_exited", _on_mouse_exited)
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	pass

func _on_pressed():
	emit_signal("skillSelected", index) # Replace with function body.


func _on_mouse_entered():
	emit_signal("skillHovered", index) # Replace with function body.


func _on_mouse_exited():
	emit_signal("skillNotHovered") 
