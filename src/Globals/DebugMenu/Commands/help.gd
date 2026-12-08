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
			for i in keywords.size():
				if i == 0:
					continue
				message += "[color=GRAY], %s[/color]" % keywords[i]
			message += ":\n"
			if verbose:
				message += command.get_verbose_help_text() + "\n"
			else:
				message += "  %s" % command.get_help_text()
			DebugMenu.print_console(message)
	
	DebugMenu.print_console("")
