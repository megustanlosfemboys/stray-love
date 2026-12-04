extends Control

@onready var sonido_hover = $SonidoHover
@onready var botones = $VBoxContainer.get_children()

func _ready():
	for boton in botones:
		boton.mouse_entered.connect(_on_boton_hover)
		boton.focus_entered.connect(_on_boton_hover)

func _on_boton_hover():
	sonido_hover.play()
