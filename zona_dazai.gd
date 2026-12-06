extends Area2D

var usado := false
var destino := ""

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

		Dialogic.signal_event.connect(_on_dialogic_signal)
		Dialogic.timeline_ended.connect(_on_timeline_terminado, CONNECT_ONE_SHOT)
		Dialogic.start("introduccion", "encontrar_a_dazai")

func _on_dialogic_signal(argumento):
	print("señal: ", argumento)
	# Si después de esta parte hay que cambiar de mapa, pon aquí el destino:
	# if argumento == "nombre_de_la_señal":
	#	destino = "res://tu_escena.tscn"

func _on_timeline_terminado():
	Dialogic.signal_event.disconnect(_on_dialogic_signal)
	Dialogic.clear(Dialogic.ClearFlags.FULL_CLEAR)
	for nodo in get_tree().root.get_children():
		if nodo.name.begins_with("DialogicLayout"):
			nodo.queue_free()
	if destino != "":
		get_tree().change_scene_to_file.call_deferred(destino)
