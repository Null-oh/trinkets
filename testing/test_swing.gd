#test swing
extends Node2D

var player = null
@onready var handle: RigidBody2D = $handle


func _process(delta: float) -> void:
	if player == null:
		pass
	else:
		player.global_position = handle.global_position
		
		if Input.is_action_just_pressed("ui_accept"):
			var player_ref = player
			
			var saved_velocity_x = player.linear_velocity.x
			player.linear_velocity = Vector2(saved_velocity_x * 1.2, -500)
			player.angular_velocity = 0
			player.gravity_scale = 1.0
			player = null
			
			Global.subject = "white"
			Global.test_subject_changed.emit("white", player_ref)

func _on_grip_area_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		player = body
		Global.swing_handle_ref = handle
		Global.subject = "swing"
