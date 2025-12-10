extends Node2D

@onready var audio_player_interactions: AudioStreamPlayer = $AudioPlayerInteractions
@onready var audio_combo_timer: Timer = $AudioComboTimer

var var_pitch: float = 1.0

func _on_child_entered_tree(node: Node) -> void:
	if node is SpriteItem:
		node.connect("player_pickedup", _on_player_pickedup)

func _on_player_pickedup() -> void:
	audio_player_interactions.pitch_scale = var_pitch
	audio_player_interactions.play()
	var_pitch += 0.01
	audio_combo_timer.start()

func _on_audio_combo_timer_timeout() -> void:
	var_pitch = 1.0
