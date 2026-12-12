extends WeaponMount
class_name TurretMount

@export var camera : ExteriorCamera

@export var azimuth_pivot : Node3D
@export var elevation_pivot : Node3D

@export_group("Rotation Limits")
@export_subgroup("Azimuth")
@export var azimuth_min : float = -90
@export var azimuth_max : float = 90

@export_subgroup("Elevation")
@export var elevation_min : float = 0
@export var elevation_max : float = 60

@export_group("Extra Configuration")
@export var upsidedown := false


func _ready() -> void:
	if Engine.is_editor_hint(): return
	
	if upsidedown:
		camera.rotation.z = PI
	else:
		camera.rotation.z = 0

func apply_turning_force(dir: Vector2):
	var i_dont_feel_like_naming_this = -1.0 if upsidedown else 1.0
	azimuth_pivot.rotation.y += dir.x * i_dont_feel_like_naming_this
	elevation_pivot.rotation.x += dir.y * i_dont_feel_like_naming_this
