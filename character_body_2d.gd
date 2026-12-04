extends CharacterBody2D

const velocidad = 150.0
@onready var animacion = $AnimatedSprite2D

func _ready():
	add_to_group("jugador")

func _physics_process(_delta):
	if Dialogic.current_timeline != null:
		velocity = Vector2.ZERO
		animacion.stop()
		move_and_slide()
		return

	velocity = Vector2.ZERO

	if Input.is_action_pressed("IZQUIERDA"):
		velocity.x = -velocidad
		animacion.play("izquierda")
	elif Input.is_action_pressed("ABAJO"):
		velocity.y = velocidad
		animacion.play("abajo")
	elif Input.is_action_pressed("ARRIBA"):
		velocity.y = -velocidad
		animacion.play("arriba")
	elif Input.is_action_pressed("DERECHA"):
		velocity.x = velocidad
		animacion.play("derecha")
	else:
		animacion.stop()

	move_and_slide()
