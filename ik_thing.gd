#@tool
extends Marker3D
class_name IKThing

@export var target : Marker3D
#@export var buddy : IKThing
@export var distance := 1.0
@export var step_time := 0.5

var tween : Tween
var down_tween : Tween
var is_stepping := false

signal step_done

@export var ray_cast_3d: RayCast3D

func get_step_point() -> Vector3:
	if ray_cast_3d:
		#print("say")
		#print(ray_cast_3d.is_colliding())
		if ray_cast_3d.is_colliding():
			#print("ray")
			return ray_cast_3d.get_collision_point()
	
	return global_position

func step():
	if is_stepping: return
	
	is_stepping = true
	if tween != null: tween.kill()
	if down_tween != null: down_tween.kill()
	
	var step_pos = global_position
	
	if ray_cast_3d:
		#print("say")
		#print(ray_cast_3d.is_colliding())
		if ray_cast_3d.is_colliding():
			#print("ray")
			step_pos = ray_cast_3d.get_collision_point()
	
	var mid_pos = target.global_position.lerp(step_pos, 0.5) + (Vector3.UP * 0.25)
	
	tween = get_tree().create_tween()
	down_tween = get_tree().create_tween()
	
	tween.set_ease(Tween.EASE_IN)
	tween.set_trans(Tween.TRANS_SINE)
	tween.tween_property(target, "global_position", mid_pos, step_time * 0.5)
	
	down_tween.set_ease(Tween.EASE_OUT)
	down_tween.set_trans(Tween.TRANS_SINE)
	down_tween.tween_await(tween.finished)
	down_tween.tween_property(target, "global_position", step_pos, step_time * 0.5)
	
	tween.finished.connect(func(): is_stepping = false; step_done.emit())

func snap_foot():
	if tween != null: tween.kill()
	if down_tween != null: down_tween.kill()
	
	target.global_position = get_step_point()


func _ready() -> void:
	await get_tree().physics_frame
	await get_tree().physics_frame
	await get_tree().physics_frame
	snap_foot()


func _process(delta: float) -> void:
	if is_stepping: return
	#if buddy:
		#if buddy.is_stepping: return
	if target.global_position.distance_to(get_step_point())  > distance:
		# Force Step
		step()
