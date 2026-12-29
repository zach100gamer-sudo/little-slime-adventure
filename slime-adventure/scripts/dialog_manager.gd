extends Node

var dialog_container : DialogContainer

func show_dialog(txt:String):
	dialog_container.dialog_text.text = txt
	dialog_container.animator.play("show_dialog")
	
func hide_dialog() -> void:
	dialog_container.animator.play("hide_dialog")
