extends Node2D

@export var projectile_scene: PackedScene
@export var spawn_interval: float = 0.75

@onready var timer: Timer = $Timer

func _ready() -> void:
	timer.wait_time = spawn_interval
	timer.timeout.connect(_on_timer_timeout)
	timer.start()

func _on_timer_timeout() -> void:
	if not projectile_scene:
		return

	var viewport_size: Vector2 = get_viewport_rect().size
	# Spawn along the left edge at a random Y position
	var spawn_pos := Vector2(-20.0, randf_range(0.0, viewport_size.y))
	# Pick a random point on the right side of the screen to fire across
	var target_pos := Vector2(viewport_size.x + 20.0, randf_range(0.0, viewport_size.y))

	var projectile := projectile_scene.instantiate()
	get_tree().current_scene.add_child(projectile)
	projectile.global_position = spawn_pos
	projectile.direction = spawn_pos.direction_to(target_pos)
