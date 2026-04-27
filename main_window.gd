extends Control


func _on_person_list_pressed() -> void:
	get_tree().change_scene_to_file("res://person_list.tscn")


func _on_rechnung_list_pressed() -> void:
	get_tree().change_scene_to_file("res://rechnungs_liste.tscn")


func _on_person_saldo_pressed() -> void:
	get_tree().change_scene_to_file("res://person_saldo.tscn")


func _on_best_way_to_pay_pressed() -> void:
	get_tree().change_scene_to_file("res://best_way_to_pay.tscn")
