extends Control

@onready var sonido_hover = $SonidoHover
@onready var botones = $VBoxContainer.get_children()

func _ready():
	for boton in botones:
		boton.mouse_entered.connect(_on_boton_hover)
		boton.focus_entered.connect(_on_boton_hover)

	$"VBoxContainer/Nueva partida".pressed.connect(_on_nueva_partida)
	$"VBoxContainer/cargar partida".pressed.connect(_on_cargar_partida)
	$VBoxContainer/configuracion.pressed.connect(_on_configuracion)
	$VBoxContainer/salir.pressed.connect(_on_salir)

func _on_boton_hover():
	if sonido_hover:
		sonido_hover.play()

func _on_nueva_partida():
	$Musica.stop()
	hide()
	Dialogic.start("introduccion")
	Dialogic.timeline_ended.connect(_on_timeline_terminado, CONNECT_ONE_SHOT)

func _on_timeline_terminado():
	Dialogic.clear(Dialogic.ClearFlags.FULL_CLEAR)
	Dialogic.clear(Dialogic.ClearFlags.FULL_CLEAR)
	for nodo in get_tree().root.get_children():
		if nodo.name.begins_with("DialogicLayout"):
			nodo.queue_free()
	get_tree().change_scene_to_file("res://mundo atsu.tscn")

	show()
	$Musica.volume_db = 0.0
	$Musica.play()

func _on_cargar_partida():
	var slot = Dialogic.Save.get_latest_slot()
	if slot.is_empty() or not Dialogic.Save.has_slot(slot):
		print("No hay partida guardada")
		return
	$Musica.stop()
	hide()
	Dialogic.Save.load(slot)

func _on_configuracion():
	print("Configuración (pendiente)")

func _on_salir():
	var tween = create_tween()
	tween.tween_property($Musica, "volume_db", -40.0, 0.5)
	await tween.finished
	get_tree().quit()
