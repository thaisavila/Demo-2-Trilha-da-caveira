extends Area2D

@export var player: CharacterBody2D

func _ready() -> void:
	body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node2D) -> void:
	print(body.name)
	if body == player:
		print("player colidiu")
		player.player_morreu()
