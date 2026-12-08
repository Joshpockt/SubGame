extends DebugCommand


func get_keywords() -> Array[String]:
	return ["set-fps","fps"]


func get_help_text() -> String:
	return "Sets the max fps"


func get_verbose_help_text() -> String:
	return "Sets the max fps"


func execute(operands: Array[String] = []):
	if operands.size() <= 0:
		#Engine.max_fps = 0
		DebugMenu.print_console("Max fps is currently \"%d\"" % Engine.max_fps)
		return
	
	var fps = operands[0].to_int()
	Engine.max_fps = fps
	if fps == 0:
		DebugMenu.print_console("Set fps to \"Unlimited\"")
	else:
		DebugMenu.print_console("Set fps to \"%d\"" % fps)
