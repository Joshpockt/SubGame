extends DebugCommand


func get_wanted_operands() -> Array[DebugMenu.OperandType]:
	return [DebugMenu.OperandType.NIL]


func get_keywords() -> Array[String]:
	return ["unregister-all-screens", "uas"]


func get_help_text() -> String:
	return "Unregisters all screens from the ScreenManager."


func get_verbose_help_text() -> String:
	return "Unregisters all screens from the ScreenManager."


func execute(_operands: Array[String] = []):
	ScreenManager.unregister_all()
	DebugMenu.print_console("Unregistered all screens")
