extends Control

var app_name = "Text Editor"
const UNTITLED = "Untitled"
var current_file = UNTITLED

@onready var menu_button_file := $MenuButtonFile
@onready var help_button = $MenuHelp

@onready var open_file_dialog := $OpenFileDialog
@onready var save_file_dialog := $SaveFileDialog

@onready var about_dialog := $AboutWindow

func _ready():
	update_window_title()
	for i in ["New File", "Open File", "Save File", "Save As File", "Quit"]:
		menu_button_file.get_popup().add_item(i)
	
	get_window().title = app_name + " - " + current_file

	for i in ["About", "Godot Website"]:
		help_button.get_popup().add_item(i)
	
	var shortcut = Shortcut.new()
	var input_event_key = InputEventKey.new()
	
	input_event_key.keycode = KEY_Q
	input_event_key.ctrl_pressed = true
	shortcut.events.append(input_event_key)
	menu_button_file.get_popup().set_item_shortcut(4, shortcut, true)

	menu_button_file.get_popup().id_pressed.connect(_on_item_pressed)
	help_button.get_popup().id_pressed.connect(_on_item_help_pressed)
	
func new_file():
	$TextEdit.text = ""
	current_file = "Untitled"
	update_window_title()
	
func save_file():
	var path = current_file
	if path == "Untitled":
		save_file_dialog.popup()
	else:
		var file = FileAccess.open(path, FileAccess.WRITE)
		file.store_string($TextEdit.text)
		file.close()
		update_window_title()

func update_window_title():
	get_window().title = app_name + " - " + current_file

func _on_item_pressed(id):
	var item_name = menu_button_file.get_popup().get_item_text(id)
	
	match item_name:
		"New File":
			new_file()
		"Open File":
			open_file_dialog.popup()
		"Save File":
			save_file()
		"Save As File":
			save_file_dialog.popup()
		"Quit":
			get_tree().quit()
		"About":
			about_dialog.popup()
	
	print(item_name + " pressed")

func _on_open_file_dialog_file_selected(path: String):
	print(path)
	var file = FileAccess.open(path, FileAccess.READ)
	$TextEdit.text = file.get_as_text()
	file.close()
	current_file = path
	update_window_title()

func _on_save_file_dialog_file_selected(path: String):
	var file = FileAccess.open(path, FileAccess.WRITE)
	file.store_string($TextEdit.text)
	file.close()
	current_file = path
	update_window_title()
	
func _on_item_help_pressed(id):
	var item_name = help_button.get_popup().get_item_text(id)
	if item_name == "About":
		about_dialog.popup_centered()
	elif item_name == "Godot Website":
		OS.shell_open("https://godotengine.org/es/")

func _on_about_window_close_requested() -> void:
	about_dialog.hide()
