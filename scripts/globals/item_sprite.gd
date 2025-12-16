extends Sprite2D

class_name SpriteItem

@onready var animation_player: AnimationPlayer = $AnimationPlayer
var player: Jugador

var area_collection: Rect2 
@onready var area_trigger: Rect2 = Rect2(global_position + Vector2(-150, -150), Vector2(300, 300))

var global_pos_anterior: Vector2

var player_entered: bool = false

var random_acceleration: float = randf_range(2.0, 3.0)

signal player_pickedup

var stats: Item:
	set(value):
		stats = value
		texture = stats.icon


func _on_tree_entered() -> void:
	player = get_tree().current_scene.find_child("Farmer")

func _ready() -> void:
	animation_player.play("droping")

func _physics_process(_delta: float) -> void:
	if global_position != global_pos_anterior:
		area_collection = Rect2(global_position + Vector2(-8, -8), Vector2(16, 16))
		global_pos_anterior = global_position
	
	if area_trigger.intersects(player.area_hitbox):
		player_entered = true
	
	if player_entered:
		global_position = global_position.move_toward(player.global_position, random_acceleration)    
	
	collection_item()

func collection_item() -> void:
	if !area_collection.intersects(player.area_hitbox):
		return
	player.add_item(stats.id, stats.num) 
	player_pickedup.emit()
	queue_free()
