extends Control

@onready var player: Jugador = get_tree().current_scene.find_child("Farmer")

@onready var animation_player_buttons: AnimationPlayer = $AnimationPlayerButtons
@onready var animation_player_seeds: AnimationPlayer = $AnimationPlayerSeeds

@onready var botones_catalyst: Array[TextureButton] = [find_child("Catalyst_Buttons").get_child(0), find_child("Catalyst_Buttons").get_child(1), find_child("Catalyst_Buttons").get_child(2), find_child("Catalyst_Buttons").get_child(3)]

@onready var textos_buttons: Array[Label] = [find_child("Scroll").find_child("Grid").find_child("Label"),find_child("Scroll").find_child("Grid").find_child("Label2"),find_child("Scroll").find_child("Grid").find_child("Label3"),find_child("Scroll").find_child("Grid").find_child("Label4"),find_child("Scroll").find_child("Grid").find_child("Label5"),find_child("Scroll").find_child("Grid").find_child("Label6")]

const RELEASED_DICTIONARY: Dictionary[int, Rect2i] = {
	0: Rect2i(0, 64, 32, 32),
	1: Rect2i(64, 64, 32, 32),
	2: Rect2i(32, 64, 32, 32),
	3: Rect2i(96, 64, 32, 32),
}

const PRESSED_DICTIONARY: Dictionary[int, Rect2i] = {
	0: Rect2i(0, 32, 32, 32),
	1: Rect2i(64, 32, 32, 32),
	2: Rect2i(32, 32, 32, 32),
	3: Rect2i(96, 32, 32, 32),
}

var is_active: bool = false
var is_bag_active: bool = false
var is_sembrar_toggled: bool = false


func _ready() -> void:
	visible = true
	animation_player_buttons.play("RESET")
	animation_player_seeds.play("RESET")
	for boton in botones_catalyst:
		boton.disabled = true

func _process(_delta: float) -> void:
	for info in textos_buttons:
		info.text = "{} seeds: {}".format(player.semillas_inventario[textos_buttons.find(info)], "{}")

func _input(event: InputEvent) -> void:
	if is_active == false:
		return
		
	for boton in botones_catalyst:
		if boton.shortcut.matches_event(event) and event.is_released() and not event.is_echo():
			boton.texture_pressed.region = RELEASED_DICTIONARY[botones_catalyst.find(boton)]
	
	for boton in botones_catalyst:
		if boton.shortcut.matches_event(event) and event.is_pressed() and not event.is_echo():
			boton.texture_pressed.region = PRESSED_DICTIONARY[botones_catalyst.find(boton)]

func _on_catalyst_tool_active() -> void:
	animation_player_buttons.play("active")
	is_active = true
	for boton in botones_catalyst:
		boton.disabled = false
	
	if is_sembrar_toggled && is_bag_active == false:
		animation_player_seeds.play("open bag")
		is_bag_active = true

func _on_catalyst_tool_inactive() -> void:
	animation_player_buttons.play("inactive")
	is_active = false
	for boton in botones_catalyst:
		boton.disabled = true

	if is_sembrar_toggled && is_bag_active:
		animation_player_seeds.play("close bag")
		is_bag_active = false

func _on_sembrar_button_toggled(toggled_on: bool) -> void:
	if toggled_on == false && is_bag_active:
		animation_player_seeds.play("close bag")
		is_sembrar_toggled = toggled_on
		is_bag_active = false
		return
	
	if toggled_on && is_bag_active == false:
		animation_player_seeds.play("open bag")
		is_sembrar_toggled = toggled_on
		is_bag_active = true
