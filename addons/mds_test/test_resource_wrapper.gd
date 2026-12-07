@tool
class_name TestResourceWrapper

static var resource: TestResource

static func _static_init() -> void:
	resource = TestResource.new()
