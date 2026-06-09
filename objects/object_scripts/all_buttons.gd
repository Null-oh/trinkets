#это тринкеты
extends Node2D


var options = []
var select
var radius : float = 0.0

func _ready():
	add_to_group("trinkets")
	initialize()
	
	#options = []
	#select = null
	#for child in get_children():
		#if child is StaticBody2D:
			#child.visible = false
			#options.append(child)
	#var i = randi_range(0, options.size())
	#select = options[i]
	#select.visible = true
	#radius = get_collision_radius()

func initialize():
	options = []
	select = null
	for child in get_children():
		if child is StaticBody2D:
			child.visible = false
			options.append(child)
	var i = randi_range(0, options.size() - 1)
	select = options[i]
	select.visible = true
	radius = get_collision_radius()

func get_collision_radius() -> float:
	var max_extent = 0.0
	var collision_node
	
	for node in options:
		if node.visible == true:
			collision_node = node.get_node_or_null("CollisionShape2D")
			if not collision_node:
				collision_node = node.get_node_or_null("CollisionPolygon2D")
	
	
	if not collision_node:
		return 0.0
	
	if collision_node is CollisionShape2D:
		
		var shape
		if collision_node.shape:
			shape = collision_node.shape
		else:
			return 0.0
		
		if shape is RectangleShape2D:
			max_extent = shape.size.length() / 2
		
		elif shape is CircleShape2D:
			max_extent = shape.radius
		
		elif shape is CapsuleShape2D:
			max_extent = max(shape.radius, shape.height / 2)
		
		elif shape is ConvexPolygonShape2D:
			for point in shape.points:
				max_extent = max(max_extent, point.length())
		
		elif shape is ConcavePolygonShape2D:
			for face in shape.get_faces():
				max_extent = max(max_extent, face.length())
	
	elif collision_node is CollisionPolygon2D:
		var polygon = collision_node.polygon
		for point in polygon:
			max_extent = max(max_extent, point.length())
	
	return max_extent
