@tool class_name TestResultUI extends FoldableContainer

@export var test_name: String = "Test":
	set(new_test_name):
		test_name = new_test_name
		display_test_title()
@export var assertion_counter: int = 0:
	set(new_assertion_counter):
		assertion_counter = new_assertion_counter
		display_test_title()
@export var success_assertion_counter: int = 0:
	set(new_success_assertion_counter):
		success_assertion_counter = new_success_assertion_counter
		display_test_title()

func display_test_title() -> void:
	title = "[%d/%d] %s" % [success_assertion_counter, assertion_counter, test_name]

func display_new_assertion(is_ok: bool, message: String) -> void:
	assertion_counter += 1
	if is_ok:
		success_assertion_counter += 1
	var label: Label = Label.new()
	label.text = message
	%VBoxContainer.add_child(label)
