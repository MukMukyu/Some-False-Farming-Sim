extends EstadoHerramienta

@onready var floor_tilemap_crops: TileMapLayer = get_tree().current_scene.find_child("Floor").find_child("Crops")

var selected_crop: int = 0
const crops: Dictionary[int, Vector2i] = {
	0: Vector2i(1, 0),
	1: Vector2i(1, 1),
	2: Vector2i(1, 2),
	3: Vector2i(1, 3),
	4: Vector2i(1, 4),
	5: Vector2i(1, 5)
}


func entrada_de_estado(event: InputEvent) -> void:
	if event.is_action_pressed("click_izq"):
		set_crop_tile()

func set_crop_tile() -> void:
	var cell_terrain_data: TileData = floor_tilemap_layer.get_cell_tile_data(clicked_cell)
	var cell_crops_data: TileData = floor_tilemap_crops.get_cell_tile_data(clicked_cell)
	
	if cell_terrain_data.terrain_set != 2:
		#print("Esto no es tierra viable para sembrar")
		return
	
	if cell_crops_data != null:
		#print("Ya plantaste aquí")
		return
	
	if player.semillas_inventario[selected_crop][1] <= 0:
		#print("No tienes suficientes semillas de ",player.semillas_inventario[selected_crop][0])
		return
	
	floor_tilemap_crops.set_cell(clicked_cell, 0, crops[selected_crop])
	player.semillas_inventario[selected_crop][1] -= 1

func _on_nabo_selected(toggled_on: bool) -> void:
	if toggled_on:
		selected_crop = 0

func _on_papa_selected(toggled_on: bool) -> void:
	if toggled_on:
		selected_crop = 1

func _on_rabano_selected(toggled_on: bool) -> void:
	if toggled_on:
		selected_crop = 2

func _on_durazno_selected(toggled_on: bool) -> void:
	if toggled_on:
		selected_crop = 3

func _on_zanahoria_selected(toggled_on: bool) -> void:
	if toggled_on:
		selected_crop = 4

func _on_lechuga_selected(toggled_on: bool) -> void:
	if toggled_on:
		selected_crop = 5
