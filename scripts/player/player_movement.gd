extends CharacterBody2D
class_name PlayerMovement

@export var move_speed: float = 220.0
@export var acceleration: float = 1100.0
@export var deceleration: float = 1400.0

@onready var sprite: Sprite2D = $Sprite2D

func _physics_process(delta: float) -> void:
	var direction := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	var target_velocity := direction * move_speed
	var rate := acceleration if direction.length_squared() > 0.0 else deceleration
	velocity = velocity.move_toward(target_velocity, rate * delta)
	move_and_slide()
	if direction.x != 0.0:
		sprite.flip_h = direction.x < 0.0
