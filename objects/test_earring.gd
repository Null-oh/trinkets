#swing
extends Node2D

@onready var handle = $part4/grip/grip

var player : RigidBody2D
var input_component : Node
@onready var joint : PinJoint2D
var got_player : bool

func _on_grip_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		got_player = true
		player = body
		
		input_component = player.get_node("InputComponent")
		input_component.jump_off_swing.connect(detach)
		
		Global.player_state = Global.PlayerState.SWING
		create_handle()
		print("player detected")

func create_handle():
	if joint:
		joint.queue_free()
		joint = null
	
	joint = PinJoint2D.new()
	joint.node_a = handle.get_path()
	joint.node_b = player.get_path()
	
	print("handle: ", joint.node_a, " and ", joint.node_b)

func detach():
	got_player = false
	player = null
	if joint:
		joint.queue_free()
		joint = null
	
	if input_component and input_component.jump_off_swing.is_connected(detach):
		input_component.jump_off_swing.disconnect(detach)
	
	if Global.player_state == Global.PlayerState.SWING:
		Global.player_state = Global.PlayerState.JUMP
	
	print("player detached")
