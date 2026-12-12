extends Station
class_name TurretStation

@export var mount : TurretMount

var mouse_motion := Vector2.ZERO

func _ready() -> void:
	super()
	#print(mount.camera.id)
	ScreenManager.get_screen_deferred(mount.camera.id, _got_texture)

#HACK
func _got_texture(screen: ViewportTexture):
	#print(screen)
	$MeshInstance3D.material_override.set("shader_parameter/screen_texture", screen)


func _control_process(_delta):
	mouse_motion *= -0.00025
	mount.apply_turning_force(mouse_motion)
	mouse_motion = Vector2.ZERO
	
	#if Input.is_action_just_pressed("shoot"):
		#mount.shoot()

func _control_input(event: InputEvent):
	if event is InputEventMouseMotion:
		#print("mouse_motion")
		mouse_motion += event.screen_relative
