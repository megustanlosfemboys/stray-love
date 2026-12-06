extends Area2D

@export var timeline := "capitulo 1"
@export var etiqueta := "club literatura"
var usado := false
var destino := ""

func _ready():
	body_entered.connect(_on_body_entered)

func _on_body_entered(body):
	if body.is_in_group("jugador") and not usado and Dialogic.current_timeline == null:
		usado = true
		Dialogic.signal_event.connect(_on_dialogic_signal)
		Dialogic.timeline_ended.connect(_on_timeline_terminado, CONNECT_ONE_SHOT)
		Dialogic.start(timeline, etiqueta)

func _on_dialogic_signal(argumento):
	print("señal: ", argumento)
	if argumento == "ir_a_ver_fecha":
		destino = "res://ver fecha.tscn"

func _on_timeline_terminado():
	Dialogic.signal_event.disconnect(_on_dialogic_signal)
	Dialogic.clear(Dialogic.ClearFlags.FULL_CLEAR)
	for nodo in get_tree().root.get_children():
		if nodo.name.begins_with("DialogicLayout"):
			nodo.queue_free()
	print("destino: '", destino, "' | escena actual: ", get_tree().current_scene.scene_file_path)
	if destino != "":
		get_tree().change_scene_to_file.call_deferred(destino)
