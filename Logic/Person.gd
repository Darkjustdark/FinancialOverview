extends Node
class_name Person

var saldo = 0
static var personPath = "user://person_list.json"

func to_dict() -> Dictionary:
		return {
		"name": name,
		"saldo": saldo
	}
	
static func _update_persons_saldo(payer: String, receiver: String, number: float):
	var persons = Person.get_list_from_file()
	for person in persons:
		if person.name == payer:
			person.saldo -= number
		elif person.name == receiver:
			person.saldo += number
	Person.save_array_to_file(persons)
	
static func get_person_by_name(name: String) -> Person:
	var persons = get_list_from_file()
	for person in persons:
		if person.name == name:
			return person
	return null

static func from_dict(data: Dictionary) -> Person:
	var person = Person.new()
	person.name = data.get("name", "")
	person.saldo = data.get("saldo", 0.0)
	return person

static func get_persons_from_dict_array(json_array: Array) -> Array:
	var persons = []
	for data in json_array:
		persons.append(from_dict(data))
	return persons

static func get_list_from_file() -> Array:
	if not FileAccess.file_exists(personPath):
		return []
	var file = FileAccess.open(personPath, FileAccess.READ)
	var json_text = file.get_as_text()
	file.close()
	var json_array = JSON.parse_string(json_text)
	if typeof(json_array) != TYPE_ARRAY:
		return []
	return get_persons_from_dict_array(json_array)
	
static func persons_to_dict_array(persons: Array):
	var dict_array = []
	for person in persons:
		dict_array.append(person.to_dict())
	return dict_array

static func save_array_to_file(persons: Array):
	var file = FileAccess.open(personPath, FileAccess.WRITE)
	file.store_string(JSON.stringify(persons_to_dict_array(persons)))
	file.close()
