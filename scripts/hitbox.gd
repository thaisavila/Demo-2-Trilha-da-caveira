class_name Hitbox
extends Area2D

signal hit_registered(hurtbox: Hurtbox)

@export var knockback_force: float = 400
@export var knockback_upward: float = 600

func _ready() -> void:
	self.area_entered.connect(_on_area_entered)

func _on_area_entered(area: Area2D) -> void:
	if area is Hurtbox:
		print('Dano registrado')
		hit_registered.emit(area)
		var direction: float = sign(area.global_position.x - global_position.x)
		if direction==0:
			direction = 1.0
		
		var knockback : Vector2 = Vector2(direction * knockback_force, -knockback_upward)
		area.take_damage()
		
