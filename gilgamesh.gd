#@tool
extends RigidBody3D

@onready var ray_cast_3d: RayCast3D = $RayCast3D

var t := 0.0
func _physics_process(delta: float) -> void:
	t += delta
	
	apply_central_force(-global_basis.z * 0.25 * mass)
	apply_torque(Vector3.UP * cos(t * 0.5) * 0.1 * mass)
	
	ray_cast_3d.target_position = to_local(global_position + (Vector3.DOWN * 2.5))
	ray_cast_3d.force_raycast_update()
	if ray_cast_3d.is_colliding():
		apply_central_force(Vector3.UP * 0.1 * mass)
		return
	
	
	apply_central_force(Vector3.DOWN * 0.2 * mass)
	#ray_cast_3d
