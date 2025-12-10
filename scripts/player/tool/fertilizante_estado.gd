extends EstadoHerramienta


func entrada_de_estado(event: InputEvent) -> void:
	if event.is_action_pressed("click_izq"):
		set_grass_tile()

func set_grass_tile() -> void:
	var cell_terrain_data: TileData = floor_tilemap_layer.get_cell_tile_data(clicked_cell)
	if cell_terrain_data == null || floor_tilemap_layer.get_cell_atlas_coords(clicked_cell) == Vector2i.ZERO:
		#print("Terreno inválido: El Tile no existe")
		return
	if cell_terrain_data.terrain_set == 0:
		#print("Ya está fertilizada")
		return
	if cell_terrain_data.terrain_set != 1:
		#print("Esto no es tierra viable para revivir")
		return
	
	var random_seed: int = randi() % 100
	if random_seed < 50:
		floor_tilemap_layer.set_cell(clicked_cell, 1, Vector2i(1, 0))
	elif random_seed >= 50 && random_seed < 88:
		floor_tilemap_layer.set_cell(clicked_cell, 1, Vector2i(2, 0))
	else: 
		floor_tilemap_layer.set_cell(clicked_cell, 1, Vector2i(3, 0))
	
	floor_tilemap_layer.set_cells_terrain_connect(Array([clicked_cell]), 0, 0)
