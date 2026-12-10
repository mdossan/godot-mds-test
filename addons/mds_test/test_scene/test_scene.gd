@tool class_name TestScene extends Node

var success: bool = true

func _enter_tree() -> void:
	var resource = TestResourceWrapper.resource
	resource.new_test_started.emit(scene_file_path)
	resource.new_assertion.connect(fail)

func _exit_tree() -> void:
	if not success:
		return
	TestResourceWrapper.resource.success_test_count += 1
	TestResourceWrapper.resource.new_assertion.disconnect(fail)

func fail(is_ok:bool, _message: String) -> void:
	if is_ok:
		return
	success = false

func test() -> void:
	Assert.equal(true, false, "No test defined")

func wait_physics_frame():
	await get_tree().physics_frame

func wait_physics_frames(number: int):
	for i in range(number):
		await get_tree().physics_frame
