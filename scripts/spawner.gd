#это спавнер
extends Node2D


@export var trinket_scene : PackedScene
#@export var spawn_area: Rect2 = Rect2(0, 0, 1000, 600)
@export var min_distance: float = 50.0
@export var spawn_count: int = 10


var zone_width: float
var zone_height: float

func _ready():
	var screen_size = get_viewport().get_visible_rect().size
	zone_width = screen_size.x
	zone_height = screen_size.y
	
	spawn()

func spawn():
	var spawned = []
	var max_attempts = 100
	
	for i in range(spawn_count):
		var attempts = 0
		var valid_position = false
		var new_position = Vector2.ZERO
		var trinket: Node2D = null
		
		while not valid_position and attempts < max_attempts:
			new_position = Vector2(
				randf_range(-zone_width / 2, zone_width / 2),
				randf_range(-zone_height / 2, zone_height / 2)
			)
			
			valid_position = true
			trinket = trinket_scene.instantiate()
			trinket.position = new_position
			add_child(trinket)
			trinket.initialize()
			
			for existing in spawned:
				var existing_radius = existing.radius
				var new_radius = trinket.radius
				var min_spacing = min_distance + existing_radius + new_radius
				
				if existing.global_position.distance_to(new_position) < min_spacing:
					valid_position = false
					break
			
			if not valid_position:
				remove_child(trinket)
				trinket.queue_free()
			attempts += 1
		
		if valid_position:
			print("trinket position: ", trinket.position, "trinket self radius: ", trinket.radius)
			spawned.append(trinket)
		else:
			trinket = trinket_scene.instantiate()
			trinket.position = new_position
			add_child(trinket)
			trinket.initialize()
			spawned.append(trinket)
			print("Warning: Could not find valid position for trinket after ", max_attempts, " attempts")
