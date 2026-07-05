class_name MovementComponent extends Node

@export var type : String

var parent
var body

func create_movement() -> void:
	parent = get_parent()
	body = parent.get_node("body")
	match type:
		"sag":
			create_sag()
		"pivot":
			create_pivot()
		"static":
			create_static()
		"grip":
			create_grip()

func create_sag():
	body.lock_rotation = true
	body.inertia = 1000.0
	var pivot = StaticBody2D.new()
	pivot.name = "pivot"
	
	var pivot_collision = CollisionShape2D.new()
	pivot_collision.shape = CircleShape2D.new()
	pivot.position = Vector2(0.0, 0.0)
	
	parent.add_child(pivot)
	pivot.add_child(pivot_collision)
	
	var spring = DampedSpringJoint2D.new()
	spring.node_a = NodePath("../pivot")
	spring.node_b = NodePath("../body")
	spring.length = 1.0
	spring.rest_length = 0.0
	spring.stiffness = 64.0
	spring.damping = 5.0
	spring.bias = 0.9
	
	parent.add_child(spring)
	
	print(parent, " : sag")

func create_pivot():
	var pivot = StaticBody2D.new()
	pivot.name = "pivot"
	pivot.position = Vector2(0, 0)
	parent.add_child(pivot)
	
	var pin = PinJoint2D.new()
	pin.softness = 0.0
	pin.node_a = NodePath("../pivot")
	pin.node_b = NodePath("../body")
	pin.softness = 0.0
	pin.bias = 0.9
	pin.position = Vector2(0.0, 0.0)
	
	parent.add_child(pin)
	pin.position = Vector2(0, 0)
	
	print(parent, " : pivot")

func create_static(): 
	body.freeze = true
	print(parent, " : static")

func create_grip():
	var grip_area = parent.get_node("grip")
	print(parent, " : grip")
