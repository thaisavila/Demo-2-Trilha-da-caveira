extends Control

@onready var tentar_nov_button: TextureButton = $TentarNovButton
@onready var menu_button: TextureButton = $MenuButton


func _ready() -> void:
	tentar_nov_button.pressed.connect(_on_tentar_nov_pressed)
	menu_button.pressed.connect(_on_menu_pressed)

	tentar_nov_button.mouse_entered.connect(_on_hover_entrou.bind(tentar_nov_button))
	tentar_nov_button.mouse_exited.connect(_on_hover_saiu.bind(tentar_nov_button))

	menu_button.mouse_entered.connect(_on_hover_entrou.bind(menu_button))
	menu_button.mouse_exited.connect(_on_hover_saiu.bind(menu_button))

	tentar_nov_button.pivot_offset = tentar_nov_button.size / 2.0
	menu_button.pivot_offset = menu_button.size / 2.0


func _on_tentar_nov_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/fase.tscn")


func _on_menu_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/telainicial.tscn")


func _on_hover_entrou(botao: TextureButton) -> void:
	var tween := create_tween()
	tween.tween_property(botao, "scale", Vector2(1.1, 1.1), 0.1)


func _on_hover_saiu(botao: TextureButton) -> void:
	var tween := create_tween()
	tween.tween_property(botao, "scale", Vector2(1.0, 1.0), 0.1)
