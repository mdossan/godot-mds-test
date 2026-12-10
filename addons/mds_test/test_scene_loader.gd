@tool
class_name TestSceneLoader

static func load(test_path: String, destination_node: Node) -> TestScene:
	var test_packed_scene: PackedScene = load(test_path)
	var test_scene: TestScene = test_packed_scene.instantiate()
	destination_node.add_child(test_scene)
	return test_scene
