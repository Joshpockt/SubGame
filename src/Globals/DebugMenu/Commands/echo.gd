extends DebugCommand


func get_wanted_operands() -> Array[DebugMenu.OperandType]:
	return [DebugMenu.OperandType.STRING]


func get_keywords() -> Array[String]:
	return ["echo"]


func get_help_text() -> String:
	return "Echos the given text into the console."


func get_verbose_help_text() -> String:
	return (
"""Echos the given text into the console.
%s""" % DebugMenu.to_note("Due to how commands are parsed, all extra spaces will be removed.
Eg. \"hello   there.\" will be changed to \"hello there.\"")
)


func execute(operands: Array[String] = []):
	DebugMenu.print_console(to_one_string(operands))
