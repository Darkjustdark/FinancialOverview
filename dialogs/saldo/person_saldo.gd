extends Control

func _selected_person_to_form():
	var personName = %Payer.get_item_text(%Payer.get_selected_id())
	%SaldoLabel.text = str(Calculator.get_person_saldo(Person.get_person_by_name(personName)))
	var list_of_participations = Calculator.get_participated_activities(personName)
	for rechnung in list_of_participations:
		var nameLabel = load("res://presets/label_blueprint.tscn").instantiate()
		nameLabel.text = rechnung.name
		%RechnungList.add_child(nameLabel)
		
		var pricePerPersonlabel = load("res://presets/label_blueprint.tscn").instantiate()
		pricePerPersonlabel.text = str(Calculator.get_price_for_person(personName, rechnung))
		%RechnungList.add_child(pricePerPersonlabel)
		
		var priceLabel = load("res://presets/label_blueprint.tscn").instantiate()
		priceLabel.text = str(rechnung.price)
		%RechnungList.add_child(priceLabel)

func _ready():
	_selected_person_to_form()


func _on_payer_option_button_item_selected(index: int) -> void:
	%RechnungList._clear_grid_but_keep_titles()
	_selected_person_to_form()


func _on_back_button_pressed() -> void:
	get_tree().change_scene_to_file("res://main_window.tscn")
