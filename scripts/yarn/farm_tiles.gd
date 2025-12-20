extends TileMapLayer

@export var base_terrain: Texture2D

func _ready() -> void:
	visible = true
	
	if base_terrain != null:
		var image_terrain: Image = base_terrain.get_image()
		
		const tile_dict: Dictionary = {
			Color(0,0,0): Vector2i.ZERO, #Void/Vacio
			Color(0,1,0): Vector2i(1, 0), #Grass/Pasto
			Color(1,1,0): Vector2i(4, 0), #Plain dirt/Tierra
			Color(1,0,0): Vector2i(0, 1), #Farmland/Tierra arada
			Color(0,1,1): Vector2i(8, 2), #Water/Agua
		}
		
		const terrain_dict: Dictionary = {
			Color(0,1,0): 0, #Grass/Pasto
			Color(1,1,0): 1, #Plain dirt/Tierra
			Color(1,0,0): 2, #Farmland/Tierra arada
			Color(0,1,1): 3, #Water/Agua
		}
		for row in range(image_terrain.get_width()):
			for column in range(image_terrain.get_height()):
				var current_pixel: Vector2i = Vector2i(row, column)
				var pixel_color: Color = Color(
					int(image_terrain.get_pixelv(current_pixel).r), 
					int(image_terrain.get_pixelv(current_pixel).g), 
					int(image_terrain.get_pixelv(current_pixel).b))
				
				set_cell(current_pixel, 1, tile_dict[pixel_color])
				
				if pixel_color != Color(0,0,0):
					set_cells_terrain_connect(Array([current_pixel]), terrain_dict[pixel_color], 0)
		
		var tiles_ocupados: Array = get_used_cells()
		for tile_ocupado_individual: Vector2i in tiles_ocupados:
			var tiles_vecinos: Array = get_surrounding_cells(tile_ocupado_individual)
			for vecino_individual: Vector2i in tiles_vecinos:
				if get_cell_source_id(vecino_individual) == -1:
					set_cell(vecino_individual, 1, Vector2i.ZERO)
