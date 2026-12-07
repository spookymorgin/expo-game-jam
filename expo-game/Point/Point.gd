extends Area2D
class_name Point

@export var min_x: float = 100.0
@export var max_x: float = 1100.0
@export var min_y: float = 50.0
@export var max_y: float = 600.0
@export var points: int = 1


func _ready() -> void:
	randomize()
	move_to_random_position()

func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		call_deferred("move_to_random_position")
		print("point")
		GameManager.add_score(points)
		




func move_to_random_position() -> void:
	var random_x = randf_range(min_x, max_x)
	var random_y = randf_range(min_y, max_y)
	position = Vector2(random_x, random_y)
