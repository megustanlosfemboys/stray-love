extends Node2D

func _ready():
	Dialogic.signal_event.connect(_on_dialogic_signal)

func _on_dialogic_signal(argumento):
	if argumento == "ir_a_mundo":
		Dialogic.timeline_ended.connect(_ir_a_mundo, CONNECT_ONE_SHOT)

func _ir_a_mundo():
	Dialogic.clear(Dialogic.ClearFlags.FULL_CLEAR)
	for nodo in get_tree().root.get_children():
		if nodo.name.begins_with("DialogicLayout"):
			nodo.queue_free()
	get_tree().change_scene_to_file("res://mundo.tscn")
