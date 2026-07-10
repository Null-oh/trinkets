class_name AnimationComponent extends Node

@export var parent : RigidBody2D
@export var sprite : AnimatedSprite2D

func _process(delta: float) -> void:
	
	if not sprite:
		return
	
	match Global.player_state:
		
		Global.PlayerState.IDLE:
			sprite.play("idle")
		
		Global.PlayerState.RUN:
			sprite.play("run")
			
			if parent.linear_velocity.x >= 0:
				sprite.flip_h = true
			else:
				sprite.flip_h = false
			
		Global.PlayerState.JUMP:
			sprite.play("run")
		
		Global.PlayerState.SWING:
			sprite.play("swing")
