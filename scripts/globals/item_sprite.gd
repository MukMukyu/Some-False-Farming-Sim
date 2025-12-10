extends Sprite2D

class_name SpriteItem

@onready var animation_player: AnimationPlayer = $AnimationPlayer
var player: Jugador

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
	global_position = global_position.move_toward(player.global_position, 2.0)    

func _on_player_entered(body: Node2D) -> void:
	if body is not Jugador:
		return
		
	body.add_item(stats.id, stats.num) 
	player_pickedup.emit()
	queue_free()
