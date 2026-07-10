#GLobal.gd
extends Node

var SPEED = 300.0
var JUMP_VELOCITY = -1200.0

enum PlayerState {IDLE, RUN, JUMP, SWING}

signal player_state_changed(new_state: PlayerState, player_ref: RigidBody2D)

var player_state : PlayerState = PlayerState.IDLE:
	set(value):
		if player_state != value:
			player_state = value
			player_state_changed.emit(value, null)
	get:
		return player_state

var swing_handle_ref : RigidBody2D = null

#debug
var player_colour : Color

#global
signal test_subject_changed(new_subject: String, player_ref: RigidBody2D)
var subject : String = "none":
	set(value):
		if subject != value:
			subject = value
			test_subject_changed.emit(value, null)

var current_player: RigidBody2D = null
