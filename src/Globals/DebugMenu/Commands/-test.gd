extends DebugCommand


func get_keywords() -> Array[String]:
	return ["test"]


func get_help_text() -> String:
	return "This is a test command."


func get_verbose_help_text() -> String:
	return ""


func execute(_operands: Array[String] = []):
	pass
