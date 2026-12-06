extends Area2D

var usado := false
var destino := "res://menu.tscn" # cámbiala por la ruta real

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

		Dialogic.timeline_ended.connect(_on_timeline_terminado, CONNECT_ONE_SHOT)
		Dialogic.start("capitulo 2", "ver fecha")

func _on_timeline_terminado():
	# Apaga con fade la música que puso Dialogic (canal "music")
	Dialogic.Audio.update_audio("music", "", {"fade_length": 1.0})

	Dialogic.clear(Dialogic.ClearFlags.FULL_CLEAR)
	for nodo in get_tree().root.get_children():
		if nodo.name.begins_with("DialogicLayout"):
			nodo.queue_free()
	get_tree().change_scene_to_file.call_deferred(destino)
