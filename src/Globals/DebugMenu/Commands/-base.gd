extends DebugCommand

func get_wanted_operands() -> Array[DebugMenu.OperandType]:
	return [DebugMenu.OperandType.NIL]


func get_keywords() -> Array[String]:
	return ["base"]


func get_help_text() -> String:
	return "This is the base command."


func get_verbose_help_text() -> String:
	return (
"""This is the base command.""")


func execute(_operands: Array[String] = []):
	pass
