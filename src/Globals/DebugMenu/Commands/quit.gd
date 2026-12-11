extends DebugCommand

func get_wanted_operands() -> Array[DebugMenu.OperandType]:
	return [DebugMenu.OperandType.NIL]

func get_keywords() -> Array[String]:
	return ["quit", "exit", "q"]


func get_help_text() -> String:
	return "Quits the game."


func get_verbose_help_text() -> String:
	return "Quits the game."


func execute(_operands: Array[String] = []):
	DebugMenu.clear_console()
	DebugMenu.print_console("[wave freq=5 amp=50]Goodbye.")
	await get_tree().create_timer(1.0).timeout
	get_tree().quit()
