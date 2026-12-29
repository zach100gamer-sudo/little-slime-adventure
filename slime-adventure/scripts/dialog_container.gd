extends MarginContainer
class_name DialogContainer

@onready var dialog_text : Label = $MarginContainer/DialogText
@onready var animator : AnimationPlayer = $AnimationPlayer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	DialogManager.dialog_container = self

# Called every frame. 'delta' is the elapsed time since the previous frame.
@warning_ignore("unused_parameter")
func _process(delta: float) -> void:
	pass
