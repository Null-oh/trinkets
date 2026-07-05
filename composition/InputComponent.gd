class_name InputComponent extends Node

var parent
var floor_ray

@export var SPEED = 300.0
@export var JUMP_VELOCITY = -1200.0

var is_on_floor : bool = false

signal jump_off_swing

func _ready() -> void:
	parent = get_parent()
	floor_ray = parent.get_node("floor_ray")
	parent.lock_rotation = true

func _physics_process(delta: float) -> void:
	if parent is not RigidBody2D:
		print("not rigid body")
		return
	
	if floor_ray is not RayCast2D:
		print("not ray")
		return
	
	is_on_floor = floor_ray.is_colliding()
	
	if !is_on_floor:
		if Global.player_state != Global.PlayerState.SWING:
			parent.linear_velocity += parent.get_gravity() * delta
		#Global.player_state = Global.PlayerState.JUMP
	
	if Input.is_action_just_pressed("ui_accept"):
		if is_on_floor:
			parent.linear_velocity.y = JUMP_VELOCITY
			Global.player_state = Global.PlayerState.JUMP
		elif Global.player_state == Global.PlayerState.SWING:
			parent.linear_velocity.y = JUMP_VELOCITY
			Global.player_state = Global.PlayerState.JUMP
			jump_off_swing.emit()
			print("jump_off_swing emitted")
	
	var direction := Input.get_axis("ui_left", "ui_right")
	
	if direction:
		parent.linear_velocity.x = direction * SPEED
	else:
		parent.linear_velocity.x = move_toward(parent.linear_velocity.x, 0, SPEED)
	
	if is_on_floor:
		if parent.linear_velocity == Vector2.ZERO:
			Global.player_state = Global.PlayerState.IDLE
		else:
			Global.player_state = Global.PlayerState.RUN
	else:
		Global.player_state = Global.PlayerState.JUMP
