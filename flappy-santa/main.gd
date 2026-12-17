extends Node

var game_over = false
var can_restart = false 

@onready var player = $Player
@onready var borders = $Borders
@onready var score_label = $UI/ScoreLabel
@onready var message_label = $UI/MessageLabel
@onready var particles = $Snow

func _ready() -> void: 
	player.died.connect(_on_player_died)

func _process(_delta: float) -> void:
	borders.position.x = player.position.x
	particles.position.x = player.position.x
	if player.started and not game_over:
		message_label.hide()
	score_label.text = str(GameManager.score)
	if can_restart and Input.is_action_just_pressed("jump"):
		get_tree().reload_current_scene()

func _on_player_died() -> void:
	game_over = true
	if GameManager.score > GameManager.high_score: 
		GameManager.high_score = GameManager.score
	GameManager.score = 0
	message_label.text = "do better man :(\npress space to try again, high score: " + str(GameManager.high_score)
	message_label.show()
	await get_tree().create_timer(0.5).timeout
	can_restart = true
