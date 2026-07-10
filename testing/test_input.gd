#test input component
extends Node

var subject
var handle
var floor_ray
var is_on_floor : bool = false

@export var SPEED = 300.0
@export var SWING = 300.0
@export var JUMP_VELOCITY = -800.0

@onready var test_player: RigidBody2D = $"../test_player"
@onready var test_swing: Node2D = $"../test_swing"


func _ready() -> void:
	Global.test_subject_changed.connect(change_subject)
	subject = null
	floor_ray = null
	handle = null

func _process(delta: float) -> void:
	if Global.subject == "null": #nothing
		return
	else: #smth
		if Global.subject == "swing": #swing
			var direction := Input.get_axis("ui_left", "ui_right")
			if direction:
				subject.apply_central_force(Vector2(direction * SWING, 0))
			else:
				pass
		elif Global.subject == "white": #not swing
			
			is_on_floor = floor_ray.is_colliding()
			
			if !is_on_floor:
				subject.linear_velocity += subject.get_gravity() * delta
			else:
				if subject.linear_velocity.y > 0:
					subject.linear_velocity.y = 0
			
			if Input.is_action_just_pressed("ui_accept") and is_on_floor:
				subject.linear_velocity.y = JUMP_VELOCITY
			
			var direction := Input.get_axis("ui_left", "ui_right")
			if direction:
				subject.linear_velocity.x = direction * SPEED
			else:
				if is_on_floor:
					subject.linear_velocity.x = move_toward(subject.linear_velocity.x, 0, SPEED)

func change_subject(new_subject: String, player_ref: RigidBody2D = null):
	match new_subject:
		"none":
			subject = null
			floor_ray = null
		"white":
			if player_ref != null:
				subject = player_ref
			else:
				subject = test_player
			floor_ray = subject.get_node("floor_ray")
		"swing":
			subject = Global.swing_handle_ref
			floor_ray = null
