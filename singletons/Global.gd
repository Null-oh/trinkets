#GLobal.gd
extends Node

enum PlayerState {IDLE, RUN, JUMP, SWING}

var player_state : PlayerState

#debug
var player_colour : Color
