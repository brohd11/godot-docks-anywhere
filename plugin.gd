@tool
extends EditorPlugin
func _get_plugin_name() -> String:
	return "Bottom Panel Mod"
func _get_plugin_icon() -> Texture2D:
	return EditorInterface.get_base_control().get_theme_icon("Node", &"EditorIcons")


func _enter_tree() -> void:
	await get_tree().create_timer(1).timeout
	EditorNodeRef.call_on_ready(_on_editor_node_ref)

func _exit_tree() -> void:
	pass


func _on_editor_node_ref():
	set_panel_layouts()

static func set_panel_layouts():
	var registered_nodes = [
		EditorNodeRef.get_node_ref(EditorNodeRef.Nodes.EDITOR_LOG),
		EditorNodeRef.get_node_ref(EditorNodeRef.Nodes.SHADER_EDITOR),
	]
	
	for dock in registered_nodes:
		if is_instance_valid(dock):
			dock.available_layouts = EditorDock.DOCK_LAYOUT_ALL


static func _get_bottom_panel() -> Node:
	return EditorNodeRef.get_node_ref(EditorNodeRef.Nodes.BOTTOM_PANEL)

static func _get_closed_dock_node() -> Node:
	return EditorNodeRef.get_node_ref(EditorNodeRef.Nodes.CLOSED_DOCKS_NODE)
