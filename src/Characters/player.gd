extends CharacterBody3D
class_name Player

@export var current_item : Item

static var mouse_users : Array[String] = []

var sub_interior : SubInterior
var sub_exterior : SubExterior
var mouse_motion := Vector2.ZERO
var can_move := true
var current_shake := 0.0
var shake_fade := 4.0

@onready var camera_3d: Camera3D = $CameraPivot/Camera3D
@onready var camera_pivot: Node3D = $CameraPivot
@onready var collision_point_sampler: CollisionPointSampler = $CameraPivot/CollisionPointSampler

static func add_mouse_user(user_name: String):
	if !mouse_users.has(user_name):
		mouse_users.append(user_name)

static func remove_mouse_user(user_name):
	if mouse_users.has(user_name):
		mouse_users.erase(user_name)

static func get_player(peer_id: int) -> Player:
	if Networking.players.has(peer_id):
		return Networking.players[peer_id]
	else:
		return null

static func get_id(player: Player) -> int:
	return Networking.players.find_key(player)


func _ready() -> void:
	camera_3d.fov = Options.player_fov
	
	if is_multiplayer_authority():
		camera_3d.current = true
		#$CameraPivot/MeshInstance3D.hide()
		$MeshInstance3D.hide()
	else:
		camera_3d.hide()
	
	var f = func(_collision_direction: Vector3, strength: float): shake_screen(strength * 0.05)
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	if sub_exterior:
		sub_exterior.sub_hit.connect(f)


func _process(delta: float) -> void:
	if Input.is_action_just_pressed("drop_item"):
		remove_item()
	
	if !mouse_users.is_empty():
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	else:
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	
	if current_item:
		$Label3D.text = "item: " + current_item.name
	else:
		$Label3D.text = "item: None"
	
	if current_shake > 0:
		current_shake = lerp(current_shake, 0.0, shake_fade * delta)
		camera_3d.position = Vector3(randf_range(-1, 1), randf_range(-1, 1), 0) * current_shake
	
	if is_multiplayer_authority():
		if sub_interior == null: return
		if collision_point_sampler.get_overlapping_areas().size() > 0:
			sub_interior.set_fog(true)
		else:
			sub_interior.set_fog(false)


func _physics_process(_delta: float) -> void:
	if !is_multiplayer_authority(): return
	
	if DebugMenu.visible: return
	
	var direction := Vector3(
		Input.get_axis("move_left", "move_right"),
		0,
		Input.get_axis("move_forward","move_backward")
	).normalized().rotated(Vector3.UP, camera_pivot.rotation.y)
	
	velocity = direction * 3.5
	if can_move: move_and_slide()
	else: velocity = Vector3.ZERO
	
	# FIXME: why is this in physics process ;-;
	if can_move:
		mouse_motion *= 0.0010
		camera_pivot.rotation.x = clamp(camera_pivot.rotation.x + mouse_motion.y, -PI/2, PI/2)
		camera_pivot.rotation.y = wrap(camera_pivot.rotation.y + mouse_motion.x, -PI, PI)
	mouse_motion = Vector2.ZERO


func _input(event: InputEvent) -> void:
	if !is_multiplayer_authority(): return
	
	if event is InputEventMouseMotion:
		if Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
			mouse_motion -= event.screen_relative

func _exit_tree() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

func shake_screen(strength: float):
	current_shake = sqrt(abs(strength / 10))

func give_item(item: Item) -> void:
	if current_item == null:
		current_item = item
		_sync_item.rpc(current_item.get_uid())

func remove_item() -> void:
	current_item = null
	_sync_item.rpc("")

@rpc("any_peer", "call_remote", "reliable")
func _sync_item(item_uid: String):
	if item_uid == "":
		current_item = null
	else:
		current_item = load(item_uid)


func set_player_controling(station: Station):
	if station == null:
		can_move = true
		
		camera_3d.fov = Options.player_fov
		
		camera_pivot.position = Vector3(0, 1.5, 0)
		camera_pivot.rotation.x = 0.0
	else:
		can_move = false
		
		camera_3d.fov = station.camera_fov
		
		global_position = station.player_standing_marker.global_position
		camera_pivot.global_position = station.camera_marker.global_position
		camera_pivot.rotation.y = station.camera_marker.global_rotation.y
		camera_pivot.rotation.x = station.camera_marker.global_rotation.x
