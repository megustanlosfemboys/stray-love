extends Node

const FINALES = ["Final Malo", "Final neutro", "epilogo final bueno"]
const MENU = "res://menu.tscn"

var timeline_actual := ""

func _ready():
	Dialogic.timeline_started.connect(_on_timeline_started)
	Dialogic.timeline_ended.connect(_on_timeline_ended)

func _on_timeline_started():
	var tl = Dialogic.current_timeline
	if tl:
		timeline_actual = tl.resource_path.get_file().get_basename()

func _on_timeline_ended():
	if timeline_actual in FINALES:
		timeline_actual = ""
		Dialogic.clear(Dialogic.ClearFlags.FULL_CLEAR)
		for nodo in get_tree().root.get_children():
			if nodo.name.begins_with("DialogicLayout"):
				nodo.queue_free()
		get_tree().change_scene_to_file.call_deferred(MENU)
