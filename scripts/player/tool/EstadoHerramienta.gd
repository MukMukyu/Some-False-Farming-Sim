extends Node

class_name EstadoHerramienta

var sig_estado: EstadoHerramienta
@onready var floor_tilemap_layer: TileMapLayer
@onready var player: Jugador
var clicked_cell: Vector2i

func proceso_de_estado_physics(_delta) -> void:
	pass

func proceso_de_estado(_delta) -> void:
	pass

func entrada_de_estado(_event: InputEvent) -> void:
	pass

func on_enter() -> void:
	pass
	
func on_exit() -> void:
	pass
