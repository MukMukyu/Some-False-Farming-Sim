extends TileMapLayer

func _ready() -> void:
	visible = true
	var tiles_ocupados: Array = get_used_cells()
	for tile_ocupado_individual: Vector2i in tiles_ocupados:
		var tiles_vecinos: Array = get_surrounding_cells(tile_ocupado_individual)
		for vecino_individual: Vector2i in tiles_vecinos:
			if get_cell_source_id(vecino_individual) == -1:
				set_cell(vecino_individual, 1, Vector2i.ZERO)
