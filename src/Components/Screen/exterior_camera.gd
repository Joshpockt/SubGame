@tool
extends Node3D
class_name ExteriorCamera

@export_category("Screen ID")
@export var id : String = ""
@export var auto_id : bool = true
@export_group("Viewport Settings")
@export var screen_size := Vector2i.ONE * 128
@export_group("Camera Settings")
@export var camera_fov : float = 75.0 :
	get():
		return $SubViewport/Camera3D.fov
	set(value):
		$SubViewport/Camera3D.fov = value

func _ready() -> void:
	#print(id)
	if Engine.is_editor_hint(): return
	
	if auto_id:
		# Attempt 10 times
		for i in 10:
			var rand_id := str(randi())
			if ScreenManager.has_id(rand_id):
				continue
			id = rand_id
			break
	#
	#print(id)
	$SubViewport.size = screen_size
	ScreenManager.register_screen($SubViewport, id)



#func _process(delta: float) -> void:
	#if Engine.is_editor_hint():
		#$SubViewport/Camera3D.global_position = global_position
		#$SubViewport/Camera3D.global_rotation = global_rotation
