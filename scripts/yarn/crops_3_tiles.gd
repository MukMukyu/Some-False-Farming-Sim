extends TileMapLayer

# Los crops tienen 5 datos dentro de su Array que constituyen a los siguientes valores en orden:
# 1.- Luz: Proporcionado por la manera que sea que meta eso
# 2.- Mutatibilidad: Valor que puede ir cambiando según la semilla que luego a ver como la pongo
# 3.- Resistencia: Igual que la mutatibilidad
# 4.- Número base de drops: Numero de items que soltará de base
# 5.- Fertilidad: Multiplicador de drops

@onready var soil: TileMapLayer = get_parent()
@onready var player: Jugador = get_tree().current_scene.find_child("Farmer")
@onready var level: Node = get_tree().current_scene.find_child("ItemPool")
@onready var stage_1: TileMapLayer = get_parent().find_child("Crops")


var item_body: PackedScene = preload("res://scenes/Other/item_body.tscn")
const items: Array = [
	preload("res://resources/items/nabo_item.tres"),
	preload("res://resources/items/papa_item.tres"),
	preload("res://resources/items/rabano_item.tres"),
	preload("res://resources/items/durazno_item.tres"),
	preload("res://resources/items/zanahoria_item.tres"),
	preload("res://resources/items/lechuga_item.tres"),
]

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
	var r_timer: int = randi_range(-200, 200)
	
	for crop in crops:
		var crop_data: TileData = get_cell_tile_data(crop)
		var soil_data: TileData = soil.get_cell_tile_data(crop)
		
		if crops_memory.has(crop) == false:
			crops_memory[crop] = 0
			
		if crops_memory[crop] < (crop_data.get_custom_data("timer")*3 + r_timer) / (1 + soil_data.get_custom_data("farm_stats")[1]):
			crops_memory[crop] += 1
			return
		
		ParticlesInteraction.display_effect(to_global(map_to_local(crop)))
		
		var num_drops: int = crop_data.get_custom_data("plant_stats")[3] * crop_data.get_custom_data("plant_stats")[4]
		for i in num_drops:
			var drop: Sprite2D = item_body.instantiate()
			level.add_child(drop)
			drop.stats = items[get_cell_atlas_coords(crop).y]
			drop.global_position = to_global(map_to_local(crop)) + Vector2(randf_range(-5, 5), randf_range(-2, 2))
		
		stage_1.set_cell(crop, 0, get_cell_atlas_coords(crop) - Vector2i(2, 0))
		set_cell(crop, 0, Vector2i(-1, -1))
		crops_memory[crop] = 0
