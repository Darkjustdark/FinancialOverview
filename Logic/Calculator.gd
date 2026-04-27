extends Node
class_name Calculator

static func get_price_for_person(name: String, rechnung: Rechnung) -> float:
	var value = 0.0
	var price_per_person = rechnung.price / rechnung.participants.size()
	if name == rechnung.payer:
		value = rechnung.price - price_per_person
	else:
		value = price_per_person * -1
	value = round(value * 100) / 100.0
	return value

static func get_participated_activities(name: String) -> Array:
	var list_of_rechnung = Rechnung.get_rechnung_from_file()
	var list_of_participated = []
	for rechnung in list_of_rechnung:
		if rechnung.has_participated(name):
			list_of_participated.append(rechnung)
	return list_of_participated

static func get_person_saldo(person: Person) -> float:
	var saldo = 0.0
	var list_of_participated = get_participated_activities(person.name)
	for rechnung in list_of_participated:
		saldo += get_price_for_person(person.name, rechnung)
	saldo = round(saldo * 100) / 100.0
	saldo += person.saldo
	return saldo

static func get_person_to_saldo_dict(persons: Array) -> Dictionary:
	var person_to_saldo = {}
	
	for person in persons:
		person_to_saldo[person.name] = Calculator.get_person_saldo(person)
	return person_to_saldo

static func get_best_steps_to_pay() -> Array:
	var persons = Person.get_list_from_file()
	var person_to_saldo = get_person_to_saldo_dict(persons)
	
	var creditors = []
	var debtors = []

	# Split into creditors and debtors
	for person in persons:
		if person_to_saldo[person.name] > 0:
			creditors.append(person.name)
		elif person_to_saldo[person.name] < 0:
			debtors.append(person.name)

	creditors.sort_custom(func(a, b): return person_to_saldo[a] > person_to_saldo[b])
	debtors.sort_custom(func(a, b): return person_to_saldo[a] < person_to_saldo[b])  # more negative first

	var transactions = []

	var i = 0
	var j = 0

	while creditors.size() > 0 and debtors.size() > 0:	
		creditors.sort_custom(func(a, b): return person_to_saldo[a] > person_to_saldo[b])
		debtors.sort_custom(func(a, b): return person_to_saldo[a] < person_to_saldo[b])
		
		var debtor = debtors[0]
		var creditor = creditors[0]
		var amount = min(-person_to_saldo[debtor], person_to_saldo[creditor])
		amount = round(amount * 100) / 100.0

		var transaction = Transaction.new()
		transaction.amount = amount
		transaction.giver = debtor
		transaction.receiver = creditor
		transaction.payed = false
		transactions.append(transaction)

		person_to_saldo[debtor] += amount
		person_to_saldo[creditor] -= amount

		# Remove fully settled people
		if abs(person_to_saldo[debtor]) < 0.01:
			debtors.remove_at(0)
		if abs(person_to_saldo[creditor]) < 0.01:
			creditors.remove_at(0)
		
		

	return transactions
