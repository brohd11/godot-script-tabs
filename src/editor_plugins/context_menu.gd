extends "res://addons/_lib/popup_wrapper/src/context_menu.gd" #! ext PopupWrapper.ContextMenu

const SLOT = CONTEXT_SLOT_SCRIPT_EDITOR

const UtilsRemote = preload("res://addons/script_tabs/src/utils/utils_remote.gd")
const UtilsLocal = preload("res://addons/script_tabs/src/utils/utils_local.gd")

signal new_tab_container(path:String, target_split:int)

func _get_menu_options(data) -> void:
	var ins = ScriptTabSingleton.get_instance()
	var current_editor = ins.script_editor_tab_container.get_current_tab_control()
	var valid_items = UtilsLocal.get_valid_containers(current_editor, ins.tab_containers, PopupWrapper.Slots.path(data))
	PopupWrapper.ContextPlugin.create_items(self, data, valid_items, _callback)


func _callback(_data, popup_path:String):
	var ins = ScriptTabSingleton.get_instance()
	var current_editor = ins.script_editor_tab_container.get_current_tab_control()
	var target_tab = UtilsLocal.get_target_tab_from_popup(popup_path)
	new_tab_container.emit(current_editor, target_tab)
