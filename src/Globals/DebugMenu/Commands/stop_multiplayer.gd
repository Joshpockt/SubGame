extends DebugCommand


func get_wanted_operands() -> Array[DebugMenu.OperandType]:
	return [DebugMenu.OperandType.NIL]


func get_keywords() -> Array[String]:
	return ["stop-multiplayer", "sm"]


func get_help_text() -> String:
	return "Kills current multiplayer instance."


func get_verbose_help_text() -> String:
	return "Kills current multiplayer instance."


func execute(_operands: Array[String] = []):
	multiplayer.multiplayer_peer = OfflineMultiplayerPeer.new()
	DebugMenu.print_console("Killed mulitplayer instance")
