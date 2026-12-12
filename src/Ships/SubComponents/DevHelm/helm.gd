extends Station
class_name Helm

@export var sub_exterior : SubExterior
@export var fuel_gauge : Gauge
@export var velocity_gauge : Gauge
@export var weapon_mount : WeaponMount

func _ready() -> void:
	super()
	if fuel_gauge:
		if sub_exterior.interior_instance:
			fuel_gauge.max_value = sub_exterior.interior_instance.max_fuel_seconds

func _process(delta: float) -> void:
	super(delta)
	if fuel_gauge:
		# FIXME: yucky yucky yucky, weak ref in my tummy ;-;
		# okay okay its not a "weak ref" but it still feels icky
		if sub_exterior.interior_instance:
			fuel_gauge.progress = sub_exterior.interior_instance.fuel_uniform
	if velocity_gauge:
		velocity_gauge.progress = sub_exterior.linear_velocity.length() / 40

func _control_process(_delta):
	var throttle_input = Input.get_axis("move_backward","move_forward")
	var steering_input = Input.get_axis("move_left","move_right")
	var vertical_input = Input.get_axis("move_down", "move_up")
	
	sub_exterior.throttle_input = throttle_input
	sub_exterior.steering_input = steering_input
	sub_exterior.vertical_input = vertical_input
	
	if Input.is_action_just_pressed("shoot"):
		if weapon_mount:
			weapon_mount.shoot()

func _on_controller_update(peer_id: int):
	sub_exterior.set_multiplayer_authority(peer_id)
	if peer_id == -1:
		sub_exterior.throttle_input = 0.0
		sub_exterior.steering_input = 0.0
		sub_exterior.vertical_input = 0.0

#@rpc("authority", "call_local", "reliable")
#func update_current_controller_id(peer_id: int):
	#if peer_id == -1:
		#current_controller_id = -1
		#SubExterior.exterior_instance.set_multiplayer_authority(1)
		#return
	#current_controller_id = peer_id
	#Networking.players[peer_id].set_player_controling(self)
	#SubExterior.exterior_instance.set_multiplayer_authority(peer_id)
