extends Node

# cmd args
# --launch_local-client
# --launch-local-server
# --launch-scene res://scene_path
# --debug-open
# --run-command command

const MAIN_MENU = preload("uid://cfcqnc2vn26mt")

func _ready() -> void:
	var args : PackedStringArray = OS.get_cmdline_args()
	
	if args.has("--debug-open"):
		DebugMenu.show()
	
	if args.has("--launch-local-client"):
		EnetNetworking.join_server("127.0.0.1")
	
	if args.has("--launch-local-server"):
		EnetNetworking.create_server()
	
	if args.has("--launch-scene"):
		var scene_index = args.find("--launch-scene") + 1
		add_child(load(args[scene_index]).instantiate())
	else:
		add_child(MAIN_MENU.instantiate())
	
	if args.has("--run-command"):
		var command := ""
		var index = args.find("--run-command")
		while true:
			index += 1
			index = wrap(index, 0, args.size())
			if args[index].begins_with("--"):
				#found_end = true
				#print("break")
				break
			command += args[index] + " "
			
		DebugMenu.enter(command)
