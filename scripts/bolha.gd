extends Area2D

@onready var score_label: Label = $"../../Player/score"
static var score:int = 0

func _ready() -> void:
	body_entered.connect(_on_body_entered)
	#score_label.text = "0"

func _process(delta: float) -> void:
	pass


func _on_body_entered(body: Node2D) -> void:
	queue_free()
	score += 1
	score_label.text = str(score)
	
