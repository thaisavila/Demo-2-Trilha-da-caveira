extends Area2D

@onready var player: CharacterBody2D = $Player
@onready var player_sprite: AnimatedSprite2D = $"../Player/Player"


func _ready() -> void:
	body_entered.connect(_on_body_entered)


func _on_body_entered(body: Node2D) -> void:
	get_tree().change_scene_to_file("res://scenes/vitoria.tscn")
