extends Control

var current_name = ""
var persons = []
	
func _add_names_to_container():
	for person in persons:
		var label = load("res://presets/label_blueprint.tscn").instantiate()
		label.text = person.name
		%PersonListContainer.add_child(label)

func _ready():
	persons = Person.get_list_from_file()
	if current_name != "":
		var person = Person.new()
		person.name = current_name
		person.saldo = 0.0
		persons.append(person)
	_add_names_to_container()
	Person.save_array_to_file(persons)

func _on_add_button_pressed() -> void:
	get_tree().change_scene_to_file("res://dialogs/persons/add_person.tscn")


func _on_back_button_pressed() -> void:
	get_tree().change_scene_to_file("res://main_window.tscn")
