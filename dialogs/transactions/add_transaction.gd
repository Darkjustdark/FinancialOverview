extends Control


func _on_back_button_pressed() -> void:
	get_tree().change_scene_to_file("res://dialogs/transactions/edit_payed_transactions.tscn")

func _form_to_transaction() -> Transaction:
	var transaction = Transaction.new()
	transaction.giver = %PayerOptionButton.get_item_text(%PayerOptionButton.get_selected_id())
	transaction.receiver = %ReceiverOptionButton.get_item_text(%ReceiverOptionButton.get_selected_id())
	transaction.amount = float(%AmountSpinBox.value)
	transaction.payed = true
	return transaction

func _on_ok_button_pressed() -> void:
	var transaction = _form_to_transaction()
	Transaction.append_to_file(transaction)
	Person._update_persons_saldo(transaction.receiver, transaction.giver, transaction.amount)
	get_tree().change_scene_to_file("res://dialogs/transactions/edit_payed_transactions.tscn")
