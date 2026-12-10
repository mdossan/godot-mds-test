@tool
extends Control

@onready var test_runner: TestRunner = %TestRunner

var test_result_ui_scene: PackedScene = preload("res://addons/mds_test/test_result_ui.tscn")
var last_test_started: TestResultUI

func _enter_tree() -> void:
	var command_palette = EditorInterface.get_command_palette()
	var command_callable = Callable(self, "_on_button_pressed")
	command_palette.add_command("Run Tests", "run_tests", command_callable, "Ctrl+T")

func _exit_tree() -> void:
	var command_palette = EditorInterface.get_command_palette()
	command_palette.remove_command("run_tests")

func _on_button_pressed() -> void:
	for node in get_tree().get_nodes_in_group("test_line_ui"):
		node.queue_free()
	test_runner.clear()
	var resource = TestResourceWrapper.resource
	resource.new_test_started.connect(_create_test_line_ui)
	resource.new_assertion.connect(_display_new_assertion)
	await test_runner.run_tests()
	%TotalTestResultLabel.text = "[%d/%d] Tests" % [resource.success_test_count, resource.total_test_count]

func _create_test_line_ui(test_name: String) -> void:
	var line: TestResultUI = test_result_ui_scene.instantiate()
	line.test_name = test_name
	last_test_started = line
	%VBoxContainer.add_child(line)

func _display_new_assertion(is_ok: bool, message: String) -> void:
	if not is_instance_valid(last_test_started):
		push_error("last_test_started should be defined")
		return
	last_test_started.display_new_assertion(is_ok, message)
