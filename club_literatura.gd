extends Area2D

@export var timeline := "capitulo 2"
@export var etiqueta := "club_literatura"
var usado := false

func _ready():
	body_entered.connect(_on_body_entered)

func _on_body_entered(body):
	if body.is_in_group("jugador") and not usado and Dialogic.current_timeline == null:
		usado = true
		Dialogic.start(timeline, etiqueta)
