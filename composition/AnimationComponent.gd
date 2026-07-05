class_name AnimationComponent extends Node

@export var parent : RigidBody2D

#debug
@export var colour : ColorRect

func _process(delta: float) -> void:
	match Global.player_state:
		Global.PlayerState.IDLE:
			Global.player_colour = Color(0.031, 1.0, 0.0)
		Global.PlayerState.RUN:
			Global.player_colour = Color(1.0, 0.0, 0.0)
		Global.PlayerState.JUMP:
			Global.player_colour = Color(0.0, 0.15, 1.0)
		Global.PlayerState.SWING:
			Global.player_colour = Color(0.967, 1.0, 0.0)
	
	colour.color = Global.player_colour
