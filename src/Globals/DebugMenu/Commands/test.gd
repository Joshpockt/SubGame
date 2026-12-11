extends DebugCommand


func get_wanted_operands() -> Array[DebugMenu.OperandType]:
	return [DebugMenu.OperandType.STRING]


func get_keywords() -> Array[String]:
	return ["test"]


func get_help_text() -> String:
	return "This is a test command."


func get_verbose_help_text() -> String:
	return "Test command to help debug the debug menu."


func execute(operands: Array[String] = []):
	var all := operands.has("all")
	if all:
		DebugMenu.print_console("Testing all...")
	else:
		DebugMenu.print_console("Test")
	
	if operands.has("note") or all:
		DebugMenu.print_console_note("This is a note")
	if operands.has("warning") or all:
		DebugMenu.print_console_warning("This is a warning")
	if operands.has("error") or all:
		DebugMenu.print_console_error("This is an error")
