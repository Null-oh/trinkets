class_name InputComponent extends Node

var subject
var floor_ray
var is_on_floor : bool = false

func _ready() -> void:
	subject = get_tree().get_first_node_in_group("player")
	floor_ray = subject.get_node("floor_ray")
	Global.player_state_changed.connect(switch_subject)
	Global.player_state = Global.PlayerState.IDLE
	
	print("player: ", subject)
	print("ray: ", floor_ray)
	print("-------")

func switch_subject(new_state: Global.PlayerState, player_ref: RigidBody2D = null) -> void:
	if new_state == Global.PlayerState.SWING:
		if Global.swing_handle_ref != null:
			subject = Global.swing_handle_ref
			print("handle: ", subject)
			print("-------")
		else:
			print("ERROR: swing_handle_ref is null!")
			print("-------")
	else:
		if player_ref != null:
			subject = player_ref
		else:
			subject = get_tree().get_first_node_in_group("player")
		floor_ray = subject.get_node("floor_ray")
		
		print("player: ", subject)
		print("ray: ", floor_ray)
		print("-------")

func _physics_process(delta: float) -> void:
	
	if subject == null:
		print("no subject")
		return
	
	if subject.is_in_group("handle"):
		if Global.player_state != Global.PlayerState.SWING:
			Global.player_state = Global.PlayerState.SWING
		
		var direction := Input.get_axis("ui_left", "ui_right")
		
		if direction:
				subject.apply_central_force(Vector2(direction * Global.SPEED, 0))
		else:
			pass
		
	elif subject.is_in_group("player"):
		
		if !floor_ray or floor_ray is not RayCast2D:
			print("not ray")
			return
		
		if Global.player_state == Global.PlayerState.SWING:
			return
		
		is_on_floor = floor_ray.is_colliding()
		
		if is_on_floor:
			
			if subject.linear_velocity.y > 0:
				subject.linear_velocity.y = 0
			
			if subject.linear_velocity == Vector2.ZERO:
				Global.player_state = Global.PlayerState.IDLE
			else:
				Global.player_state = Global.PlayerState.RUN
		
		else:
			subject.linear_velocity += subject.get_gravity() * delta
			Global.player_state = Global.PlayerState.JUMP
		
		if Input.is_action_just_pressed("ui_accept") and is_on_floor:
			
			subject.linear_velocity.y = Global.JUMP_VELOCITY
			
			if Global.player_state != Global.PlayerState.SWING:
				Global.player_state = Global.PlayerState.JUMP
			
			is_on_floor = false
		
		
		var direction := Input.get_axis("ui_left", "ui_right")
		
		if direction:
			subject.linear_velocity.x = direction * Global.SPEED
		else:
			if is_on_floor:
				subject.linear_velocity.x = move_toward(subject.linear_velocity.x, 0, Global.SPEED)
	
	else:
		print("smth wrong with the subject")
