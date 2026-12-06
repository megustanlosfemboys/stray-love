extends Area2D

var usado := false

func _ready():
	body_entered.connect(_on_body_entered)

func _on_body_entered(body):
	if body.is_in_group("jugador") and not usado and Dialogic.current_timeline == null:
		usado = true

		var escena = get_tree().current_scene
		if escena.has_node("musicamapa"):
			var musica = escena.get_node("musicamapa")
			var tween = create_tween()
			tween.tween_property(musica, "volume_db", -40.0, 1.0)
			tween.tween_callback(musica.stop)

		Dialogic.start("introduccion", "encontrar_a_dazai")
