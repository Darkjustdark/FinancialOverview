extends Control

var list_of_rechnung = []
var current_rechnung: Rechnung

func _ready():
	list_of_rechnung = Rechnung.get_rechnung_from_file()
	
	if current_rechnung != null:
		var found = false
		for rechnung in list_of_rechnung:
			if current_rechnung.name == rechnung.name:
				rechnung.payer = current_rechnung.payer
				rechnung.price = current_rechnung.price
				rechnung.participants = current_rechnung.participants
				found = true
		if not found:
			list_of_rechnung.append(current_rechnung)

	_add_names_to_container()
	Rechnung.save_rechnung_to_file(list_of_rechnung)

func _add_names_to_container():
	for rechnung in list_of_rechnung:
		var button = load("res://presets/button_blueprint.tscn").instantiate()
		button.text = rechnung.name
		button.pressed.connect(_on_edit_button_pressed.bind(button))
		%RechnungListContainer.add_child(button)

func _on_edit_button_pressed(button: Button):
	var next_scene = load("res://dialogs/bills/edit_rechnung.tscn").instantiate()
	var list_of_rechnung = Rechnung.get_rechnung_from_file()
	for rechnung in list_of_rechnung:
		if rechnung.name == button.text:
			next_scene.rechnung= rechnung
	get_tree().root.add_child(next_scene)
	get_tree().current_scene.queue_free()
	get_tree().current_scene = next_scene

func _on_back_button_pressed() -> void:
	get_tree().change_scene_to_file("res://main_window.tscn")


func _on_add_button_pressed() -> void:
	get_tree().change_scene_to_file("res://dialogs/bills/add_rechnung.tscn")
