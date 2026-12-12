extends Node3D
class_name WeaponMount

@export var barrel : Marker3D
@export var projectile_scene : PackedScene

@export var max_ammo := 1
@export var exterior : SubExterior

var ammo := 0:
	set(value):
		ammo = clamp(value, 0, max_ammo)
	get():
		return 100

var fully_loaded : bool:
	get():
		return ammo == max_ammo

func add_ammo(ammount):
	ammo = clamp(ammo + ammount, 0, max_ammo)
	sync_ammo.rpc(ammo)

func shoot():
	sync_shoot.rpc()

@rpc("any_peer", "call_local", "reliable")
func sync_shoot() -> void:
	if ammo > 0:
		ammo -= 1
		print("shoot")
		var projectile_instance : Node3D = projectile_scene.instantiate()
		exterior.add_sibling(projectile_instance)
		projectile_instance.global_transform = barrel.global_transform
		if projectile_instance is RigidBody3D:
			projectile_instance.linear_velocity = exterior.linear_velocity
			projectile_instance.linear_velocity += -exterior.global_basis.z * 75

@rpc("any_peer", "call_remote", "reliable")
func sync_ammo(new_ammo: int) -> void:
	ammo = new_ammo
