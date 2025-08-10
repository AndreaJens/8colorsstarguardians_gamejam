extends Button

@export var value = -1
signal button_clicked(value : int)
# Called when the node enters the scene tree for the first time.
func _ready():
	connect("pressed", emitValueOnClick)
	pass # Replace with function body.
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	pass

func emitValueOnClick():
	emit_signal("button_clicked", value)
