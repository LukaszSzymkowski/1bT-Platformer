class_name Enemy
extends RigidBody2D
@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var ray_cast_l: RayCast2D = $"../Ray cast L"
@onready var ray_cast_r: RayCast2D = $"../Ray cast R"
@onready var ray_cast_cr: RayCast2D = $"../Ray cast CR"
@onready var ray_cast_cl: RayCast2D = $"../Ray cast CL"
@onready var ray_cast_up: RayCast2D = $"../Ray cast UP"

var impuls = false
var walking = 0.0
var stunned = false
var stunned_timer = 0.0
var in_collision_with_attack = false

func _ready() -> void:
	pass

func _physics_process(_delta: float) -> void:
	ray_cast_l.position = position + Vector2(-15, 0)
	ray_cast_r.position = position + Vector2(15 , 0)
	ray_cast_cl.position = position
	ray_cast_cr.position = position
	ray_cast_up.position = position
	if !ray_cast_l.is_colliding() or ray_cast_cl.is_colliding():
		walking = 60
	elif !ray_cast_r.is_colliding() or ray_cast_cr.is_colliding():
		walking = -60
	
 
func _integrate_forces(state: PhysicsDirectBodyState2D) -> void:
	if !stunned:
		state.linear_velocity.x = walking

func _process(delta: float) -> void:
	stunned_timer = maxf(stunned_timer - delta, 0.0)
	stunned = stunned_timer > 0.0

func take_hit(from_position: Vector2) -> void:
	stunned_timer = 1.0
	stunned = true
	var direction := 1.0 if global_position.x >= from_position.x else -1.0
	apply_central_impulse(Vector2(direction * 130.0, -100.0))
