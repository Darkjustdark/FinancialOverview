extends Control

var persons = []
var personPath = "user://person_list.json"

func _add_names_to_container():
	for person in persons:
		var checkbox = load("res://presets/check_box_blueprint.tscn").instantiate()
		checkbox.text = person.name
		%PersonListBox.add_child(checkbox)

func _ready():
	persons = Person.get_list_from_file()
	_add_names_to_container()

func _on_cancel_button_pressed() -> void:
	get_tree().change_scene_to_file("res://dialogs/bills/rechnungs_liste.tscn")

func _get_rechnung_from_container() -> Rechnung:
	var rechnung = Rechnung.new()
	rechnung.name = %NameTextEdit.text
	rechnung.price = %PriceSpinBox.value
	rechnung.payer = %PayerOptionButton.get_item_text(%PayerOptionButton.get_selected_id())
	
	for checkbox in %PersonListBox.get_children():
		if checkbox is CheckBox:
			if checkbox.button_pressed:
				rechnung.participants.append(checkbox.text)
	
	return rechnung

func _on_ok_button_pressed() -> void:
	var rechnung = _get_rechnung_from_container()
	var next_scene = load("res://dialogs/bills/rechnungs_liste.tscn").instantiate()
	next_scene.current_rechnung = rechnung
	get_tree().root.add_child(next_scene)
	get_tree().current_scene.queue_free()
	get_tree().current_scene = next_scene
