@tool
class_name TestRunner extends Node

@export var tests_folder_path: String = "res://tests"

func run_test_and_exit() -> void:
	await run_tests()

func clear() -> void:
	TestResourceWrapper._static_init()

func run_tests():
	var test_paths: Array[String] = TestFinder.find(tests_folder_path)
	for test_path in test_paths:
		var test_scene = TestSceneLoader.load(test_path, self)
		await test_scene.test()
		test_scene.queue_free()
		await test_scene.tree_exited
