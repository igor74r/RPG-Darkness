extends CharacterBody2D
class_name PlayerMovement

@export var move_speed: float = 220.0
@export var acceleration: float = 1100.0
@export var deceleration: float = 1400.0

@onready var sprite: Sprite2D = $Sprite2D

func _ready() -> void:
	_add_key_binding("ui_up", KEY_W)
	_add_key_binding("ui_down", KEY_S)
	_add_key_binding("ui_left", KEY_A)
	_add_key_binding("ui_right", KEY_D)

func _add_key_binding(action: StringName, key: Key) -> void:
	var event := InputEventKey.new()
	event.physical_keycode = key
	if not InputMap.action_get_events(action).any(func(existing: InputEvent) -> bool: return existing is InputEventKey and existing.physical_keycode == key):
		InputMap.action_add_event(action, event)

func _physics_process(delta: float) -> void:
	var direction := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	var target_velocity := direction * move_speed
	var rate := acceleration if direction.length_squared() > 0.0 else deceleration
	velocity = velocity.move_toward(target_velocity, rate * delta)
	move_and_slide()
	if direction.x != 0.0:
		sprite.flip_h = direction.x < 0.0
