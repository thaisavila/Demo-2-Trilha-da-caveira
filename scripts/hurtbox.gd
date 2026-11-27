class_name Hurtbox
extends Area2D

signal damage_received(knockback : Vector2)

func take_damage(knockback: Vector2 = Vector2.ZERO):
	damage_received.emit(knockback)
