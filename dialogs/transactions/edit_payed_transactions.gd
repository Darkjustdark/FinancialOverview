extends Control

func _ready():
	var transactions = Transaction.get_transactions_from_file()
	for transaction in transactions:
		var receiverLabel = load("res://presets/label_blueprint.tscn").instantiate()
		receiverLabel.text = transaction.receiver
		%TransactionList.add_child(receiverLabel)
		
		var amountLabel = load("res://presets/label_blueprint.tscn").instantiate()
		amountLabel.text = str(transaction.amount)
		%TransactionList.add_child(amountLabel)
		
		var payerLabel = load("res://presets/label_blueprint.tscn").instantiate()
		payerLabel.text = transaction.giver
		%TransactionList.add_child(payerLabel)
		
		var payedCheckBox = load("res://presets/check_box_blueprint.tscn").instantiate()
		payedCheckBox.button_pressed = transaction.payed
		%TransactionList.add_child(payedCheckBox)

func _on_back_button_pressed() -> void:
	get_tree().change_scene_to_file("res://dialogs/transactions/best_way_to_pay.tscn")


func _on_ok_button_pressed() -> void:
	var children = %TransactionList.get_children()
	
	for i in range(children.size()):
		var checkBox = children[i]
		if checkBox is CheckBox:
			if not checkBox.button_pressed:
				if i > 4:
					var transaction = Transaction.new()
					transaction.receiver = children[i - 3].text
					transaction.amount = float(children[i - 2].text)
					transaction.giver = children[i - 1].text
					transaction.payed = true
					Transaction.remove_transaction_from_file(transaction)
					
				Person._update_persons_saldo(children[i - 3].text, children[i - 1].text, float(children[i - 2].text))
				checkBox.queue_free()
				children[i - 3].queue_free()
				children[i - 2].queue_free()
				children[i - 1].queue_free()
	
	get_tree().change_scene_to_file("res://dialogs/transactions/best_way_to_pay.tscn")

func _on_add_button_pressed() -> void:
	get_tree().change_scene_to_file("res://dialogs/transactions/add_transaction.tscn")
