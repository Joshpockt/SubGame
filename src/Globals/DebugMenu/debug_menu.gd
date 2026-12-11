extends CanvasLayer

enum OperandType {
	NIL,
	STRING,
	INT,
	FLOAT,
	COLOR,
	VEC2,
	VEC3,
	DIR,
	FILE,
	SCENE,
}

@onready var fps_label: Label = %FPSLabel
@onready var frame_time_label: Label = %FrameTimeLabel
@onready var frames_label: Label = %FramesLabel
@onready var ticks_label: Label = %TicksLabel
@onready var client_or_server_label: Label = %ClientOrServerLabel

@onready var line_edit: LineEdit = %LineEdit
#@onready var line_edit_2: LineEdit = %LineEdit2

@onready var rich_text_label: RichTextLabel = %RichTextLabel
#@onready var rich_text_label_2: RichTextLabel = %RichTextLabel2

var commands : Array[DebugCommand] = []
var file_system := DirAccess.open("res://")

func _ready() -> void:
	close()
	
	clear_console()
	
	line_edit.text_submitted.connect(enter)
	
	var directory_path = "res://src/Globals/DebugMenu/Commands/"
	var directory = DirAccess.open(directory_path)
	var files = directory.get_files()
	
	var added_keywords : Array[String] = []
	for file in files:
		if file.begins_with("-") or file.ends_with(".uid"):
			continue
		
		var script = load(directory_path + file)
		if script is Script:
			var command = Node.new()
			command.set_script(script)
			for keyword in command.get_keywords():
				if added_keywords.has(keyword):
					push_error("Keyword has already been added.")
				else:
					added_keywords.append(keyword)
			commands.append(command)
			add_child(command)

func open():
	show()
	line_edit.grab_focus()

func close():
	hide()
	Player.remove_mouse_user("DebugMenu")

func enter(text: String):
	#print_debug(text)
	line_edit.clear()
	if text == "":
		return
	
	var operands := text.split(" ", false)
	var keyword := operands[0]
	operands.remove_at(0)
	
	for command: DebugCommand in commands:
		if command.get_keywords().has(keyword):
			command.execute(operands)
			return
	
	print_console_error("Could not find the command: \"%s\"" % keyword)

func to_note(text: String, type: String = "NOTE") -> String:
	return "[color=cyan]%s[/color]: " % type + text + "\n"

func to_warning(text: String, type: String = "WARNING") -> String:
	return "[color=yellow][wave freq=5]%s[/wave][/color]: " % type + text + "\n"

func to_error(text: String, type: String = "WARNING") -> String:
	return "[color=red][shake rate=20 level=15]%s[/shake][/color]: " % type + text + "\n"

func print_console(text: String):
	rich_text_label.text += text + "\n"

func print_console_note(text: String, type: String = "NOTE"):
	rich_text_label.text += to_note(text, type)

func print_console_warning(text: String, type: String = "WARNING"):
	rich_text_label.text += to_warning(text, type)

func print_console_error(text: String, type: String = "ERROR"):
	rich_text_label.text += to_error(text, type)

func clear_console():
	rich_text_label.text = ""

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("debug_menu"):
		if !visible:
			open()
			Player.add_mouse_user("DebugMenu")
		else:
			close()
	
	if visible:
		#rich_text_label_2.text = rich_text_label.text
		#line_edit_2.text = line_edit.text
		line_edit.placeholder_text = file_system.get_current_dir()
		fps_label.text = "FPS: " + str(Engine.get_frames_per_second())
		frame_time_label.text = "Frame Time ms: " + str(Performance.get_monitor(Performance.TIME_PROCESS) * 1000)
		frames_label.text = "Frames Drawn: " + str(Engine.get_frames_drawn())
		ticks_label.text = "Game Ticks: " + str(Engine.get_physics_frames())
		client_or_server_label.text = "Multiplayer ID: " + str(multiplayer.get_unique_id())
