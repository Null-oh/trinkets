extends RigidBody2D


@export var SPEED = 300.0
@export var JUMP_VELOCITY = -1200.0

var is_on_floor : bool = false
@onready var floor_ray = $RayCast2D

func _physics_process(delta: float) -> void:
	if !is_on_floor:
		linear_velocity += get_gravity() * delta
		
	
	if Input.is_action_just_pressed("ui_accept") and is_on_floor:
		linear_velocity.y = JUMP_VELOCITY
	
	is_on_floor = floor_ray.is_colliding()
	
	var direction := Input.get_axis("ui_left", "ui_right")
	if direction:
		linear_velocity.x = direction * SPEED
	else:
		linear_velocity.x = move_toward(linear_velocity.x, 0, SPEED)
