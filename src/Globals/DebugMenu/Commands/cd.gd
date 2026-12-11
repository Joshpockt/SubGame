extends DebugCommand


func get_wanted_operands() -> Array[DebugMenu.OperandType]:
	return [DebugMenu.OperandType.DIR]


func get_keywords() -> Array[String]:
	return ["change-directory", "cd"]


func get_help_text() -> String:
	return "Changes current directory."


func get_verbose_help_text() -> String:
	return "Changes current directory."


func execute(operands: Array[String] = []):
	if operands.size() <= 0:
		DebugMenu.file_system.change_dir("res://")
		return
	
	if operands[0].begins_with("res://"):
		var error = DebugMenu.file_system.change_dir(operands[0])
		if error != OK:
			DebugMenu.print_console_error(str(error))
	else:
		#if DebugMenu.file_system.get_directories().has(operands[0]):
			#print(DebugMenu.file_system.get_current_dir())
		var path = DebugMenu.file_system.get_current_dir()
		if path == "res://":
			DebugMenu.file_system.change_dir(path + operands[0])
		else:
			DebugMenu.file_system.change_dir(path + "/" + operands[0])
	
	#DebugMenu.print_console("")
