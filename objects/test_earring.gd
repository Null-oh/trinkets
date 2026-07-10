#swing
extends Node2D

@onready var handle = $part4

var player : RigidBody2D = null
var input_component : Node

func _ready() -> void:
	handle.add_to_group("handle")

func _on_grip_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		player = body
		Global.swing_handle_ref = handle
		Global.player_state = Global.PlayerState.SWING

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
			
			Global.player_state = Global.PlayerState.JUMP
			Global.player_state_changed.emit(Global.PlayerState.JUMP, player_ref)
