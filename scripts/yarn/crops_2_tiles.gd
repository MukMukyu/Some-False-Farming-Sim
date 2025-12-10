extends TileMapLayer

# Los crops tienen 5 datos dentro de su Array que constituyen a los siguientes valores en orden:
# 1.- Luz: Proporcionado por la manera que sea que meta eso
# 2.- Mutatibilidad: Valor que puede ir cambiando según la semilla que luego a ver como la pongo
# 3.- Resistencia: Igual que la mutatibilidad

@onready var soil: TileMapLayer = get_parent()
@onready var player: Jugador = get_tree().current_scene.find_child("Farmer")
@onready var stage_3: TileMapLayer = get_parent().find_child("Crops3")

var crops_memory: Dictionary = {}


func _ready() -> void:
	visible = true

func _on_tick() -> void:
	if get_used_cells().is_empty():
		return
	
	crop_delete()
	
	if get_used_cells().is_empty():
		return
	
	crops_grow()

func crop_delete() -> void:
	var crops: Array = get_used_cells()
	
	for crop in crops:
		var soil_data: TileData = soil.get_cell_tile_data(crop)
		
		if soil_data.get_custom_data("farm_stats")[0] == 0:
			set_cell(crop, 0, Vector2i(-1, -1))
			
			if crops_memory.has(crop):
				crops_memory.erase(crop)

func crops_grow() -> void:
	var crops: Array = get_used_cells()
	var r_timer: int = randi_range(-100, 100)
	
	for crop in crops:
		var crop_data: TileData = get_cell_tile_data(crop)
		var soil_data: TileData = soil.get_cell_tile_data(crop)
		
		if crops_memory.has(crop) == false:
			crops_memory[crop] = 0
			
		if crops_memory[crop] < (crop_data.get_custom_data("timer")*2 + r_timer) / (1 + soil_data.get_custom_data("farm_stats")[1]):
			crops_memory[crop] += 1
			return
		
		stage_3.set_cell(crop, 0, get_cell_atlas_coords(crop) + Vector2i(1, 0))
		set_cell(crop, 0, Vector2i(-1, -1))
		crops_memory[crop] = 0
