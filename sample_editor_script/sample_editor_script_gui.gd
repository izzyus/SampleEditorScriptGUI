@tool
## This is the graphical user interface used by the sample editor script.
class_name SampleEditorScriptGUI
extends Control

## A reference of the editor script.
var _editor_script: SampleEditorScript

## Sets the editor script reference.
func set_editor_script(editor_script: SampleEditorScript) -> void:
	_editor_script = editor_script
