extends Node3D
class_name Graph3D
## A generalized class for handling nodes connected by edges.
##
## NOTE, FIXME: This class is baiscally just a wrapper for A*.
## This should probably be written as its own thing, but wrapping
## A* just saves me alot of time now. And shouldn't be too hard to
## fix down the line.

# NOTE: This is not safe to access outside of this script as it is
# Likely to change.
## @experimental
var vertices : Dictionary[int, GraphVertex3D]
var astar := AStar3D.new()

func _setup_vertex(vertex: GraphVertex3D):
	pass

func add_vertex(vertex: GraphVertex3D) -> void:
	var id = astar.get_available_point_id()
	if vertices.has(id):
		push_error("Vertex could not be added, as its already added.")
	astar.add_point(id, vertex.global_position)
	
	vertices[id] = vertex

func remove_vertex(vertex: GraphVertex3D) -> void:
	# Check if vertex is even in the graph
	var id = vertices.find_key(vertex)
	if id == null:
		push_error("Vertex does not exist in this graph.")
		return
	
	astar.remove_point(id)
	vertices.erase(id)

func add_edge(vertex_a: GraphVertex3D, vertex_b: GraphVertex3D, bi_directional:= true) -> void:
	var id_a = vertices.find_key(vertex_a)
	var id_b = vertices.find_key(vertex_b)
	# If either a or b does not exist in the graph then don't connect them.
	if id_a == null or id_b == null:
		return
	
	astar.connect_points(id_a, id_b, bi_directional)

func get_connected_vertices(vertex: GraphVertex3D) -> Array[GraphVertex3D]:
	var id = vertices.find_key(vertex)
	if id == null:
		push_error("Vertex does not exist in this graph.")
		return []
	
	var result : Array[GraphVertex3D] = []
	for i in astar.get_point_connections(id):
		#assert(vertices.find_key(i) != null)
		result.append(vertices[i])
	
	return result

func are_vertices_connected(vertex_a: GraphVertex3D, vertex_b: GraphVertex3D) -> bool:
	var id_a = vertices.find_key(vertex_a)
	var id_b = vertices.find_key(vertex_b)
	# If either a or b does not exist in the graph then don't connect them.
	if id_a == null or id_b == null:
		push_error("Vertex or vertices do not exist in this graph.")
		return false
	
	return astar.are_points_connected(id_a, id_b)

func set_vertex_disabled(vertex: GraphVertex3D, disabled) -> void:
	var id = vertices.find_key(vertex)
	if id == null:
		push_error("Vertex does not exist in this graph.")
		return
	
	astar.set_point_disabled(id, disabled)

func get_vertex_path(vertex_start: GraphVertex3D, vertex_end: GraphVertex3D):
	var id_start = vertices.find_key(vertex_start)
	var id_end = vertices.find_key(vertex_end)
	# If either a or b does not exist in the graph then don't connect them.
	if id_start == null or id_end == null:
		push_error("Vertex or vertices do not exist in this graph.")
		return []
	
	var result : Array[GraphVertex3D] = []
	var id_path := astar.get_id_path(id_start, id_end, false)
	for id in id_path:
		#assert(vertices.find_key(i) != null)
		result.append(vertices[id])
	return result
