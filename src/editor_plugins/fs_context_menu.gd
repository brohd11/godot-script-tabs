extends "res://addons/_lib/popup_wrapper/src/context_menu.gd" #! ext PopupWrapper.ContextMenu

const SLOT = CONTEXT_SLOT_FILESYSTEM

const UtilsRemote = preload("res://addons/script_tabs/src/utils/utils_remote.gd")
const ScriptListManager = UtilsRemote.ScriptListManager
const UtilsLocal = preload("res://addons/script_tabs/src/utils/utils_local.gd")

func _get_menu_options(data) -> void:
	var paths = PopupWrapper.Slots.selected_files(data)
	if paths.size() != 1:
		return
	
	var selected = paths[0]
	var text_types = ScriptListManager.get_text_file_types()
	if selected.ends_with("/") or not selected.get_extension() in text_types:
		return
	
	var valid_items = ScriptTabSingleton.get_valid_containers_for_path(selected)
	PopupWrapper.ContextPlugin.create_items(self, data, valid_items, _callback)


func _callback(data, popup_path:String):
	var paths = PopupWrapper.Slots.selected_files(data)
	var target = UtilsLocal.get_target_tab_from_popup(popup_path)
	ScriptTabSingleton.open_script(paths[0], target, FileSystemSingleton.get_instance())
