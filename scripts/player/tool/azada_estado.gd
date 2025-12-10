extends EstadoHerramienta


func entrada_de_estado(event: InputEvent) -> void:
	if event.is_action_pressed("click_izq"):
		set_farm_tile()

func set_farm_tile() -> void:
	var cell_terrain_data: TileData = floor_tilemap_layer.get_cell_tile_data(clicked_cell)
	if cell_terrain_data == null || floor_tilemap_layer.get_cell_atlas_coords(clicked_cell) == Vector2i.ZERO:
		#print("Terreno inválido: El Tile no existe")
		return
	if cell_terrain_data.terrain_set == 2:
		#print("Ya está harado")
		return
	if cell_terrain_data.terrain_set != 1:
		#print("Esto no es tierra viable para harar")
		return
		
	floor_tilemap_layer.set_cell(clicked_cell, 1, Vector2i(0, 1))
	floor_tilemap_layer.set_cells_terrain_connect(Array([clicked_cell]), 2, 0)
