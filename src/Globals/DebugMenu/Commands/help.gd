extends DebugCommand


func get_keywords() -> Array[String]:
	return ["help", "h", "?"]


func get_help_text() -> String:
	return (
"""prints all commands that you can use. Also try \"-v\" for verbose mode."""
)


func get_verbose_help_text() -> String:
	return (
"""Prints all commands that you can use.
Verbose mode [color=GRAY][-v, -verbose][/color]:
 Prints extra information about each command."""
)


func execute(operands: Array[String] = []):
	var verbose := false
	if operands.has("-v") or operands.has("-verbose"):
		verbose = true
	
	for command in DebugMenu.commands:
			var keywords = command.get_keywords()
			var message = "[color=CYAN]" + keywords[0] + "[/color]"
			
			var wanted_operands := ""
			if command.get_wanted_operands().is_empty():
				wanted_operands = "Unknown"
			else:
				for want in command.get_wanted_operands():
					match want:
						DebugMenu.OperandType.NIL:
							wanted_operands += "None"
						DebugMenu.OperandType.STRING:
							wanted_operands += "String"
						DebugMenu.OperandType.INT:
							wanted_operands += "Int"
						DebugMenu.OperandType.FLOAT:
							wanted_operands += "Float"
						DebugMenu.OperandType.COLOR:
							wanted_operands += "Color"
						DebugMenu.OperandType.VEC2:
							wanted_operands += "Vector2"
						DebugMenu.OperandType.VEC3:
							wanted_operands += "Vector3"
						DebugMenu.OperandType.DIR:
							wanted_operands += "Directory"
						DebugMenu.OperandType.FILE:
							wanted_operands += "File"
						DebugMenu.OperandType.SCENE:
							wanted_operands += "Scene"
						_:
							wanted_operands += "ERROR UNKNOWN OPERAND TYPE"
			
			for i in keywords.size():
				if i == 0:
					continue
				message += "[color=GRAY], %s[/color]" % keywords[i]
			message += ": [color=DODGER_BLUE](%s)[/color]\n" % wanted_operands
			if verbose:
				message += command.get_verbose_help_text() + "\n"
			else:
				message += "  %s" % command.get_help_text()
			DebugMenu.print_console(message)
	
	DebugMenu.print_console("")
