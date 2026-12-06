extends Node

const MENU = "res://menu.tscn"
var volver := false

func _ready():
	Dialogic.timeline_started.connect(_on_timeline_started)
	Dialogic.signal_event.connect(_on_signal)
	Dialogic.timeline_ended.connect(_on_timeline_ended)

func _on_signal(arg):
	if arg == "volver_menu":
		volver = true

func _on_timeline_ended():
	if volver:
		volver = false
		Dialogic.clear(Dialogic.ClearFlags.FULL_CLEAR)
		for nodo in get_tree().root.get_children():
			if nodo.name.begins_with("DialogicLayout"):
				nodo.queue_free()
		get_tree().change_scene_to_file.call_deferred(MENU)
