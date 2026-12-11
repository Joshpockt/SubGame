extends Node3D
class_name TurretMount

@export var azimuth_max_rotation : float
@export var elevation_max_rotation : float

@export var azimuth_pivot : Node3D
@export var elevation_pivot : Node3D

@export var barrel : Marker3D
@export var screen_id : String = "TURRET"
