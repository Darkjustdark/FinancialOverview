extends Node
class_name Rechnung

var price = 0.0
var payer = ""
	
var participants = []
static var rechnungPath = "user://rechnung_list.json"

func has_participated(name: String) -> bool:
	for participant in participants:
		if participant == name:
			return true
	return false 

func to_dict() -> Dictionary:
	return {
		"name": name,
		"price": price,
		"payer": payer,
		"participants": participants
	}

static func from_dict(data: Dictionary) -> Rechnung:
	var rechnung = Rechnung.new()
	rechnung.name = data.get("name", "")
	rechnung.price = data.get("price", 0.0)
	rechnung.payer = data.get("payer", "")
	rechnung.participants = data.get("participants", [])
	return rechnung

static func rechnungen_to_dict_array(rechnungen: Array) -> Array:
	var dict_array = []
	for rechnung in rechnungen:
		dict_array.append(rechnung.to_dict())
	return dict_array

static func get_rechnungen_from_dict_array(json_array: Array) -> Array:
	# Recreate objects
	var rechnungen = []
	for data in json_array:
		rechnungen.append(from_dict(data))

	return rechnungen

static func get_rechnung_from_file() -> Array:
	if not FileAccess.file_exists(rechnungPath):
		return []
	var file = FileAccess.open(rechnungPath, FileAccess.READ)
	var json_text = file.get_as_text()
	file.close()
	var json_array = JSON.parse_string(json_text)
	if typeof(json_array) != TYPE_ARRAY:
		return []
	return Rechnung.get_rechnungen_from_dict_array(json_array)

static func save_rechnung_to_file(list_of_rechnung: Array):
	var file = FileAccess.open(rechnungPath, FileAccess.WRITE)
	file.store_string(JSON.stringify(Rechnung.rechnungen_to_dict_array(list_of_rechnung)))
	file.close()
