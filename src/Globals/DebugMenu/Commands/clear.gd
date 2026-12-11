extends DebugCommand


func get_wanted_operands() -> Array[DebugMenu.OperandType]:
	return [DebugMenu.OperandType.NIL]


func get_keywords() -> Array[String]:
	return ["clear", "c"]


func get_help_text() -> String:
	return "Clears the debug console."


func get_verbose_help_text() -> String:
	return "Clears the debug console."


func execute(_operands: Array[String] = []):
	DebugMenu.clear_console()
