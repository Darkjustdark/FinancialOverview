extends OptionButton

var persons = []
var personPath = "user://person_list.json"

func _load_person_data():
	if FileAccess.file_exists(personPath):
		var file = FileAccess.open(personPath, FileAccess.READ)
		var content = file.get_as_text()
		var data = JSON.parse_string(content)
		if typeof(data) == TYPE_ARRAY:
			persons = data

func _ready():
	_load_person_data()
	for person in persons:
		add_item(person.name)
