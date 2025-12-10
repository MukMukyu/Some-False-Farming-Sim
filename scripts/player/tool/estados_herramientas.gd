extends Node

class_name EstadosHerramientas

@export var estado_actual: EstadoHerramienta

@onready var fertilizante: EstadoHerramienta = $Fertilizante
@onready var pala: EstadoHerramienta = $Pala
@onready var azada: EstadoHerramienta = $Azada
@onready var plantar: EstadoHerramienta = $Plantar

@onready var selection_DATA: Sprite2D = get_parent().find_child("Selection")
@onready var floor_tilemap_layer_DATA: TileMapLayer = get_tree().current_scene.find_child("Floor")
@onready var player_DATA: Jugador = get_tree().current_scene.find_child("Farmer")

var item_activo:bool = false

var hovered_tile: Vector2i


func _ready() -> void:
	var estado_presente: Array[EstadoHerramienta]
	for child in get_children():
		if(child is EstadoHerramienta):
			estado_presente.append(child)
			
			child.floor_tilemap_layer = floor_tilemap_layer_DATA
			child.player = player_DATA
			
		else:
			push_warning("El nodo hijo " + child.name + " no es un estado para los Estados")

func _process(delta: float) -> void:
	if item_activo == false:
		return
	
	estado_actual.proceso_de_estado(delta)

func _physics_process(delta: float) -> void:
	if item_activo == false:
		return
	hovered_tile = get_tile_in_range()
	selection_DATA.global_position = floor_tilemap_layer_DATA.map_to_local(hovered_tile)
	
	estado_actual.clicked_cell = hovered_tile
	
	if(estado_actual.sig_estado != null):
		switch_states(estado_actual.sig_estado)
		
	estado_actual.proceso_de_estado_physics(delta)

func _input(event: InputEvent) -> void:
	if item_activo == false:
		return
	
	estado_actual.entrada_de_estado(event)
	

func switch_states(nuevo_estado: EstadoHerramienta) -> void:
	if(estado_actual != null):
		estado_actual.on_exit()
		estado_actual.sig_estado = null
		
	estado_actual = nuevo_estado
	estado_actual.on_enter()

func get_tile_in_range() -> Vector2i:
	var mouse_pos: Vector2 = floor_tilemap_layer_DATA.get_global_mouse_position()
	var player_pos: Vector2 = player_DATA.global_position
	
	var dir: Vector2 = mouse_pos - player_pos
	var dist: float = dir.length()
	
	if dist <= 75.0:
		var local: Vector2i = floor_tilemap_layer_DATA.to_local(mouse_pos)
		return floor_tilemap_layer_DATA.local_to_map(local)
	
	var clamped_point: Vector2 = player_pos + dir.normalized() * 75.0
	
	var local_clamped: Vector2i = floor_tilemap_layer_DATA.to_local(clamped_point)
	return floor_tilemap_layer_DATA.local_to_map(local_clamped)

func _on_catalyst_tool_active() -> void:
	item_activo = true

func _on_catalyst_tool_inactive() -> void:
	item_activo = false

func _on_fertilizar_button_pressed() -> void:
	if item_activo == false:
		return
	
	estado_actual.sig_estado = fertilizante
	#print("Fertilizando")

func _on_pala_button_pressed() -> void:
	if item_activo == false:
		return
	
	estado_actual.sig_estado = pala
	#print("Limpiando")

func _on_azada_button_pressed() -> void:
	if item_activo == false:
		return
	
	estado_actual.sig_estado = azada
	#print("Arando")

func _on_sembrar_button_pressed() -> void:
	if item_activo == false:
		return
	
	estado_actual.sig_estado = plantar
	#print("Plantando")
