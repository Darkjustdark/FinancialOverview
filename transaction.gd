extends Node
class_name Transaction
var amount = 0.0
var receiver = ""
var giver = ""
var payed = false

static var transactionPath = "user://transactions.json"

func to_dict() -> Dictionary:
		return {
		"amount": amount,
		"receiver": receiver,
		"giver": giver,
		"payed": payed
	}

static func append_to_file(transaction: Transaction):
	var transactions = get_transactions_from_file()
	transactions.append(transaction)
	save_array_to_file(transactions)
	
static func transactions_to_dict_array(transactions: Array):
	var dict_array = []
	for transaction in transactions:
		dict_array.append(transaction.to_dict())
	return dict_array

static func remove_transaction_from_file(transaction: Transaction):
	var transactions = get_transactions_from_file()
	for i in range(transactions.size() -1, -1, -1):
		if transaction.giver == transactions[i].giver and transaction.receiver == transactions[i].receiver:
			if transaction.payed == transactions[i].payed and transaction.amount == transactions[i].amount:
				transactions.remove_at(i)
	save_array_to_file(transactions)

static func save_array_to_file(transactions: Array):
	var file = FileAccess.open(transactionPath, FileAccess.WRITE)
	file.store_string(JSON.stringify(transactions_to_dict_array(transactions)))
	file.close()

static func from_dict(data: Dictionary) -> Transaction:
	var transaction = Transaction.new()
	transaction.receiver = data.get("receiver", "")
	transaction.amount = data.get("amount", 0.0)
	transaction.giver = data.get("giver", "")
	transaction.payed = data.get("payed", [])
	return transaction

static func get_transaction_from_dict_array(json_array: Array) -> Array:
	var transactions = []
	for data in json_array:
		transactions.append(from_dict(data))

	return transactions

static func get_transactions_from_file() -> Array:
	if not FileAccess.file_exists(transactionPath):
		return []
	var file = FileAccess.open(transactionPath, FileAccess.READ)
	var json_text = file.get_as_text()
	file.close()
	var json_array = JSON.parse_string(json_text)
	if typeof(json_array) != TYPE_ARRAY:
		return []
	return get_transaction_from_dict_array(json_array)
