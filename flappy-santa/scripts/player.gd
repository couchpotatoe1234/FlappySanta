extends CharacterBody2D

const JUMP_VELOCITY = -200

func _ready() -> void:
	pass


func _physics_process(delta: float) -> void:
	velocity = get_gravity()
	if Input.is_action_just_pressed("jump"):
		print("jump")
		velocity.y = JUMP_VELOCITY
	move_and_slide()
