@tool
extends EditorPlugin

var dock_scene = preload("res://addons/mds_test/dock.tscn")
var dock

func _enable_plugin() -> void:
	# Add autoloads here.
	pass

func _disable_plugin() -> void:
	# Remove autoloads here.
	pass

func _enter_tree() -> void:
	var dock_node = dock_scene.instantiate()
	dock = EditorDock.new()
	dock.add_child(dock_node)
	dock.title = "MDS Test"
	dock.default_slot = DOCK_SLOT_BOTTOM
	add_dock(dock)
	print("plugin enter tree")

func _exit_tree() -> void:
	remove_dock(dock)
	dock.queue_free()
	print("plugin exit tree")
