@tool
## This is a sample editor script that opens a window with a graphical user interface inside.
class_name SampleEditorScript
extends EditorScript

## The graphical user interface scene that is going to be shown in the editor script window.
const GUI_SCENE: PackedScene = preload("./sample_editor_script_gui.tscn")
## The default size of the editor script window.
const WINDOW_DEFAULT_SIZE: Vector2 = Vector2(300, 500)

## A reference of the opened editor script window.
var _window: Window
## A reference of the graphical user interface instance.
var _gui: SampleEditorScriptGUI

## This method is executed by the Editor when File > Run is used.
func _run() -> void:
	# Create a new window
	_window = Window.new()
	# Set the window to use the default size as its minimum size
	_window.min_size = WINDOW_DEFAULT_SIZE
	# Set a title to the new window
	_window.title = "Sample Editor Script"
	# Set up the close request of the window
	_window.close_requested.connect(
		func() -> void:
		_window.queue_free()
	)

	# Open the newly created window
	EditorInterface.popup_dialog(_window, Rect2(Vector2(100,100), WINDOW_DEFAULT_SIZE))

	# Instantiate the GUI
	_gui = GUI_SCENE.instantiate()
	# Self reference this script in the GUI
	_gui.set_editor_script(self)
	# Add the GUI to the window
	_window.add_child(_gui)
