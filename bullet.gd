extends Area2D

@export var speed: float = 500.0
var direction: Vector2 = Vector2.UP

func _physics_process(delta: float) -> void:
	position += direction * speed * delta

func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	queue_free()

func _on_body_entered(_body: Node2D) -> void:
	queue_free()
