extends Area2D

@export var timeline := "introduccion"
@export var etiqueta := "encontrar_a_dazai"
var usado := false

func _ready():
	body_entered.connect(_on_body_entered)
	var escena = get_tree().current_scene
	if escena and escena.has_node("musicamapa"):
		var musica = escena.get_node("musicamapa")
		var tween = create_tween()
		tween.tween_property(musica, "volume_db", -40.0, 1.5)
		tween.tween_callback(musica.stop)

func _on_body_entered(body):
	if body.is_in_group("jugador") and not usado and Dialogic.current_timeline == null:
		usado = true
		Dialogic.start(timeline, etiqueta)
