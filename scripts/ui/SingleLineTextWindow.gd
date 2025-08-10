class_name SingleLineTextWindow extends PanelContainer

@export var fontSize : int = 32

var alignmentString = {
	Database.Alignment.Left : "left",
	Database.Alignment.Right : "right",
	Database.Alignment.Center : "center"
}

func setText(text : String, alignmentStyle : Database.Alignment = Database.Alignment.Center):
	var textToWrite = "[font_size=" + str(fontSize) + "]" + \
					"[" + alignmentString[alignmentStyle] + "]" + \
					text
	$TextLabel.text = textToWrite
	
func setFontSize(newSize):
	fontSize = newSize

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	pass
