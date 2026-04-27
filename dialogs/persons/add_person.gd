extends Control

func _ready():
	pass

func _on_back_button_pressed() -> void:
	get_tree().change_scene_to_file("res://dialogs/persons/person_list.tscn")

func _on_ok_button_pressed() -> void:
	var name = $NameEdit.text
	var next_scene = load("res://dialogs/persons/person_list.tscn").instantiate()
	next_scene.current_name = name
	get_tree().root.add_child(next_scene)
	get_tree().current_scene.queue_free()
	get_tree().current_scene = next_scene
