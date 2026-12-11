extends DebugCommand


func get_wanted_operands() -> Array[DebugMenu.OperandType]:
	return [DebugMenu.OperandType.SCENE]


func get_keywords() -> Array[String]:
	return ["change-scene", "cs"]


func get_help_text() -> String:
	return "Changes current scene to path provided."


func get_verbose_help_text() -> String:
	return "Changes current scene to path provided."


func execute(operands: Array[String] = []):
	if operands.size() <= 0:
		DebugMenu.print_console_error("No path provided.")
		return
	if !operands[0].ends_with(".tscn") or operands[0].ends_with(".scn"):
		operands[0] += ".tscn"
	
	var path = DebugMenu.file_system.get_current_dir()
	if DebugMenu.file_system.get_current_dir() == "res://":
		path += operands[0]
	else:
		path += "/" + operands[0]
	
	print(path)
	
	var scene : Resource = load(path)
	var error = get_tree().change_scene_to_packed(scene)
	if error == OK:
		DebugMenu.print_console("Changed scene to: \"%s\"" % str(scene.resource_path))
	if error == Error.ERR_INVALID_PARAMETER:
		DebugMenu.print_console_error("\"%s\" is not a vaild path." % operands[0])
