extends Node2D

@onready var movement_component: MovementComponent = $MovementComponent
@onready var body: RigidBody2D = $body

#PinJoint angular limit
var angle_limit : float = 25.0

func _ready() -> void:
	movement_component.create_movement()

func _process(_delta: float) -> void:
	match movement_component.type:
		#"sag":
			#body.lock_rotation = true
		"pivot":
			var current_rotation = body.rotation_degrees
			if current_rotation < -angle_limit:
				body.rotation_degrees = -angle_limit
				body.angular_velocity = 0.0
			elif current_rotation > angle_limit:
				body.rotation_degrees = angle_limit
				body.angular_velocity = 0.0
			else: pass
