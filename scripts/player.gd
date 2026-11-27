extends CharacterBody2D

@onready var player: AnimatedSprite2D = $Player
@onready var hurtbox: Hurtbox = $Hurtbox
@onready var life_label: Label = $lifeLabel

@export var speed: float = 140.0
@export var jump_velocity: float = -350.0
@export var gravity: float = 1200.0

var vidas = 2
var esta_pulando:float = false
var esta_abaixado:float = false
var esta_levando_dano := false

func player_morreu():
	esta_levando_dano = true
	player.play("caiu")
	speed = 0.0
	jump_velocity = 0.0
	
	await get_tree().create_timer(1.5).timeout
	get_tree().change_scene_to_file("res://scenes/game_over.tscn")

func _ready() -> void:
	$Hurtbox.damage_received.connect(_on_damage_received)
	$Hitbox.hit_registered.connect(_on_hit_registered)
	atualizar_vidas()

func atualizar_vidas() -> void:
	life_label.text = str(vidas)

func _on_damage_received(knockback : Vector2):
	vidas -=1
	atualizar_vidas()
	if vidas <=0:
		player_morreu()
	
func _on_hit_registered(hurtbox_target: Hurtbox):
	print("hitbox detectou")
	if velocity.y > 0:
		velocity.y = jump_velocity
	
func _physics_process(delta: float) -> void:
	# Aplica gravidade sempre que o player não estiver no chão
	if not is_on_floor():
		velocity.y += gravity * delta

	# Pulo
	if Input.is_action_just_pressed("pular") and is_on_floor():
		velocity.y = jump_velocity
		esta_pulando = true
		
	elif is_on_floor():
		esta_pulando = false
	
	# Movimento horizontal
	var direction := Input.get_axis("andar_esquerda", "andar_direita")
	if direction != 0:
		velocity.x = direction * speed
	else:
		velocity.x = move_toward(velocity.x, 0.0, 2000 * delta)
		
	# Animação
	# Animação
	if esta_levando_dano:
		player.play("caiu")
	elif not is_on_floor():
		player.play("pular")
	elif direction != 0:
		player.play("correr")
	elif Input.is_action_pressed("abaixar"):
		player.play("abaixar")
	else:
		player.play("padrao")	

	move_and_slide()

	# Vira o sprite conforme a direção
	if !esta_levando_dano:
		if direction != 0:
			if direction < 0:
				player.flip_h = true
			else:
				player.flip_h = false
