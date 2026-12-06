extends Area2D

var usado := false
var destino := "res://ver fecha.tscn"

func _ready():
	body_entered.connect(_on_body_entered)

func _on_body_entered(body):
	if body.is_in_group("jugador") and not usado and Dialogic.current_timeline == null:
		usado = true
		Dialogic.timeline_ended.connect(_on_timeline_terminado, CONNECT_ONE_SHOT)
		Dialogic.start("capitulo 1", "club literatura")

func _on_timeline_terminado():
	print("club: timeline terminó, voy a ", destino)
	Dialogic.clear(Dialogic.ClearFlags.FULL_CLEAR)
	for nodo in get_tree().root.get_children():
		if nodo.name.begins_with("DialogicLayout"):
			nodo.queue_free()
	get_tree().change_scene_to_file.call_deferred(destino)
