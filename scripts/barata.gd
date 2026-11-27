extends CharacterBody2D

@onready var wall_detector: RayCast2D = $RayCast2D
@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var hurtbox: Hurtbox = $Hurtbox

var SPEED := 30.0
const GRAVITY := 1200.0

var jump_velocity_ : float = -250
var direction := -1

func _ready() -> void:
	hurtbox.damage_received.connect(_on_damage_received)
	$hitbox.hit_registered.connect(_on_hit_registered)

func _on_damage_received(knockback: Vector2) -> void:
	print("Inimigo recebeu dano")
	#velocity.y = jump_velocity_
	sprite.play("hurt")
	collision_mask = 0

func _on_hit_registered(hurtbox_target: Hurtbox):
	collision_mask = 0

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity.y += GRAVITY * delta

	velocity.x = direction * SPEED

	move_and_slide()

	if wall_detector.is_colliding():
		direction *= -1
		wall_detector.target_position.x = 16 * direction

	if direction == 1:
		sprite.flip_h = false
	else:
		sprite.flip_h = true
