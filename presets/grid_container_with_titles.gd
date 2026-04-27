extends GridContainer

func _clear_grid_but_keep_titles():
	var children = %RechnungList.get_children()
	
	for i in range(columns, children.size()):
		%RechnungList.remove_child(children[i])
		children[i].queue_free()


func _on_back_button_pressed() -> void:
	get_tree().change_scene_to_file("res://main_window.tscn")
