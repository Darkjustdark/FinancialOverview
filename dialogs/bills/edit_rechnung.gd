extends Control

var persons = []
var personPath = "user://person_list.json"
var rechnung: Rechnung 

func _add_names_to_container():
	for person in persons:
		var checkbox = load("res://presets/check_box_blueprint.tscn").instantiate()
		checkbox.text = person.name
		%PersonListBox.add_child(checkbox)

func _get_index_by_text(option_button: OptionButton, search_text: String) -> float:
	for i in option_button.item_count:
		if option_button.get_item_text(i) == search_text:
			return i
	return -1  # Not found

func _check_person_boxes(rechnung: Rechnung):
	for person in rechnung.participants:
		for checkBox in %PersonListBox.get_children():
			if person == checkBox.text:
				checkBox.button_pressed = true

func _rechnung_to_form(rechnung: Rechnung):
	%NameTextEdit.text = rechnung.name
	%PriceSpinBox.value = rechnung.price
	%PayerOptionButton.select(_get_index_by_text(%PayerOptionButton, rechnung.payer))
	_check_person_boxes(rechnung)
				
func _ready():
	persons = Person.get_list_from_file()
	_add_names_to_container()
	_rechnung_to_form(rechnung)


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
