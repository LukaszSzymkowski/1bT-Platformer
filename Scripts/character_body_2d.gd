extends CharacterBody2D
@onready var player_sprite: Sprite2D = $Player_sprite
@onready var hit_area: Area2D = $Hit_area

var current_orb: Node2D

const SPEED = 150.0
const JUMP_VELOCITY = -350.0

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("Jump") and (is_on_floor() or is_instance_valid(current_orb)):
		velocity.y = JUMP_VELOCITY

	var direction := Input.get_axis("Left", "Right")
	
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	if direction < 0: player_sprite.flip_h = true
	elif direction > 0: player_sprite.flip_h = false
	
	var attack_offset = -60.0 if player_sprite.flip_h else 0.0
	hit_area.position = Vector2(attack_offset, 0.0)
	
	move_and_slide()

func set_jump_orb(orb: Node2D) -> void:
	current_orb = orb

func clear_jump_orb(orb: Node2D) -> void:
	if current_orb == orb:
		current_orb = null

func _unhandled_input(_event: InputEvent) -> void:
	if Input.is_action_just_pressed("Attack"):
		attack()

func attack() -> void:
	for body in hit_area.get_overlapping_bodies():
		if body is Enemy:
			body.take_hit(global_position)
