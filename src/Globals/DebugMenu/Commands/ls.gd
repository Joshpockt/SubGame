extends DebugCommand


func get_wanted_operands() -> Array[DebugMenu.OperandType]:
	return [DebugMenu.OperandType.NIL]


func get_keywords() -> Array[String]:
	return ["list", "ls"]


func get_help_text() -> String:
	return "Lists files and folders in current directiory."


func get_verbose_help_text() -> String:
	return "Lists files and folders in current directiory."


func execute(_operands: Array[String] = []):
	#var file_system := DirAccess.open("res://")
	for i in DebugMenu.file_system.get_directories():
		DebugMenu.print_console("[color=CYAN]" + i + "/" + "[/color]")
	for i in DebugMenu.file_system.get_files():
		DebugMenu.print_console(i)
	
	DebugMenu.print_console("")
