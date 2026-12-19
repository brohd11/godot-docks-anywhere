@tool
extends EditorPlugin

func _get_plugin_name() -> String:
	return "DocksAnywhere"

func _enter_tree() -> void:
	await get_tree().create_timer(3).timeout
	set_panel_layouts()

static func set_panel_layouts(layout:=EditorDock.DOCK_LAYOUT_ALL):
	var registered_nodes = EditorInterface.get_base_control().find_children("*", "EditorDock",true, false)
	for dock in registered_nodes:
		if is_instance_valid(dock):
			dock.available_layouts = layout
