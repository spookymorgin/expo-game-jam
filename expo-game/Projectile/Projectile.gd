extends Area2D

@export var speed: float = 400.0
var direction: Vector2 = Vector2.RIGHT

func _ready() -> void:
	rotation = direction.angle()

func _physics_process(delta: float) -> void:
	global_position += direction * speed * delta

#func _on_body_entered


func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		#$CollisionShape2D.set_deferred("disabled", true)
		queue_free()
		print("hit")
		get_tree().reload_current_scene()
		GameManager.reset_score()
