extends EstadoHerramienta

@onready var floor_tilemap_crops: TileMapLayer = get_tree().current_scene.find_child("Floor").find_child("Crops")


func entrada_de_estado(event: InputEvent) -> void:
	if event.is_action_pressed("click_izq"):
		set_dirt_tile()

func set_dirt_tile() -> void:
	var cell_terrain_data: TileData = floor_tilemap_layer.get_cell_tile_data(clicked_cell)

	if cell_terrain_data == null || floor_tilemap_layer.get_cell_atlas_coords(clicked_cell) == Vector2i.ZERO:
		#print("Terreno inválido: El Tile no existe")
		return
	if cell_terrain_data.terrain_set == 1:
		#print("Ya está limpio")
		return
		
	delete_crop()
	
	var random_seed: int = randi() % 100
	if random_seed < 33:
		floor_tilemap_layer.set_cell(clicked_cell, 1, Vector2i(4, 0))
	elif random_seed >= 33 && random_seed < 66:
		floor_tilemap_layer.set_cell(clicked_cell, 1, Vector2i(5, 0))
	else: 
		floor_tilemap_layer.set_cell(clicked_cell, 1, Vector2i(6, 0))
	
	floor_tilemap_layer.set_cells_terrain_connect(Array([clicked_cell]), 1, 0)

func delete_crop() -> void:
	var cell_crops_data: TileData = floor_tilemap_crops.get_cell_tile_data(clicked_cell)
	
	if cell_crops_data == null:
		#print("Nada que borrar aqui master")
		return
		
	floor_tilemap_crops.set_cell(clicked_cell, 0, Vector2i(-1, -1))
