extends Node3D

@onready var dev_fish: RigidBody3D = $DevFish

const FORCE = 8000

func _ready() -> void:
	if is_multiplayer_authority():
		dev_fish.apply_central_impulse(Vector3.UP * FORCE)
		squingus()

func squingus():
	await get_tree().create_timer(8.0).timeout
	dev_fish.apply_central_impulse(
		Vector3(
			randf_range(-1,1),
			randf_range(-1,1),
			randf_range(-1,1),
		).normalized() * FORCE
	)
	call_deferred("squingus")
