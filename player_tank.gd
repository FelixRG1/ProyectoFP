extends CharacterBody2D

const SPEED = 200.0
const BULLET_SCENE = preload("res://bullet.tscn")

var facing_dir: Vector2 = Vector2.DOWN

func _physics_process(_delta: float) -> void:
	var dir := Vector2.ZERO

	if Input.is_action_pressed("ui_right"):
		dir = Vector2.RIGHT
	elif Input.is_action_pressed("ui_left"):
		dir = Vector2.LEFT
	elif Input.is_action_pressed("ui_down"):
		dir = Vector2.DOWN
	elif Input.is_action_pressed("ui_up"):
		dir = Vector2.UP

	if dir != Vector2.ZERO:
		facing_dir = dir
		rotation = facing_dir.angle() - PI / 2
		velocity = dir * SPEED
	else:
		velocity = Vector2.ZERO

	move_and_slide()

	if Input.is_action_just_pressed("ui_accept"):
		shoot()

func shoot() -> void:
	var bullet = BULLET_SCENE.instantiate()
	get_parent().add_child(bullet)
	bullet.global_position = $Torreta/Bocacañon.global_position
	bullet.direction = facing_dir
	bullet.rotation = facing_dir.angle() + PI / 2
	
