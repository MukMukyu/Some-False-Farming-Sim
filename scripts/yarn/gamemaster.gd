extends Node2D

@onready var audio_player_interactions: AudioStreamPlayer = $AudioPlayerInteractions
@onready var audio_combo_timer: Timer = $AudioComboTimer
@onready var player_farmer: Jugador = $Farmer
@onready var floor_tilemap: TileMapLayer = $Floor

var increase_pitch: float = 1.0
var increase_timer: float = 3.0

func _on_child_entered_tree(node: Node) -> void:
	if node is SpriteItem:
		node.connect("player_pickedup", _on_player_pickedup)
		
func _on_player_pickedup() -> void:
	audio_player_interactions.pitch_scale = (log(increase_pitch) / log(10)) + 0.5
	audio_player_interactions.play()
	increase_pitch += 0.1
	audio_combo_timer.wait_time = clamp(3.0 - (log(increase_timer) / log(10)), 0, 3.0)
	audio_combo_timer.start()
	increase_timer += 1

func _on_audio_combo_timer_timeout() -> void:
	increase_pitch = 1.0
	increase_timer = 3.0
