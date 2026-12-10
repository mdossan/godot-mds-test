@tool
class_name TestResource
extends Resource

signal new_test_started(test_name: String)
signal new_assertion(is_ok: bool, message: String)

var assertion_counter: int = 0
var assertion_success_counter: int = 0
var assertion_fail_counter: int = 0

var total_test_count: int = 0
var success_test_count: int = 0

func record_assertion(is_ok: bool, message: String):
	assertion_counter += 1
	if is_ok:
		assertion_success_counter += 1
	else:
		assertion_fail_counter += 1
		push_error(message)
	new_assertion.emit(is_ok, message)
