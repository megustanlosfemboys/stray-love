extends Area2D

@export var destino := "res://cafeteria.tscn"
var usado := false

func _ready():
	body_entered.connect(_on_body_entered)

func _on_body_entered(body):
	if body.is_in_group("jugador") and not usado:
		usado = true
		get_tree().change_scene_to_file.call_deferred(destino)
