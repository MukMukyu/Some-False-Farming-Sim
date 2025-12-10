extends Sprite2D

@onready var player: Jugador = get_parent()
@onready var label: Label = $Label
@onready var selection: Sprite2D = $Selection

# 6 = derecha | -6 = izquierda
var catalyst_offset_x_estados: int = 6

var catalyst_frame_x_requerido: int = 0

var is_tool_active: bool = false
signal tool_active
signal tool_inactive

const A_onda: int = 2
const B_onda: float = 0.1
const C_onda: float = 5
var x_onda: float


func _ready() -> void:
	position.x = -catalyst_offset_x_estados

func _process(_delta: float) -> void:
	flip()
	determinar_offset_catalyst()
	
	if is_tool_active == true:
		return
	
	onda_senoidal()

func _physics_process(_delta: float) -> void:
	move_offset_catalyst()
	sprite_change_catalyst()

func onda_senoidal() -> void:
	offset.y = (A_onda * sin(B_onda * x_onda)) - C_onda
	
	while x_onda < 377: 
		x_onda += 0.1
		return
	x_onda = 0

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("q") && is_tool_active == true:
		is_tool_active = false
		tool_inactive.emit()
		frame_coords.y = 0
		selection.visible = false
		label.text = "Active: False"
		return
	
	if event.is_action_pressed("q") && is_tool_active == false:
		is_tool_active = true
		tool_active.emit()
		selection.visible = true
		frame_coords.y = 1
		label.text = "Active: True"

func flip() -> void:
	flip_h = position.x > 0

func move_offset_catalyst() -> void:
	if position.x == catalyst_offset_x_estados:
		return
	position.x = move_toward(position.x, catalyst_offset_x_estados, 0.5)

func determinar_offset_catalyst() -> void:
	if player.dir == player.isometric_dir[2]:
		catalyst_offset_x_estados = 6
		catalyst_frame_x_requerido = 1
		return
	elif player.dir == player.isometric_dir[1]:
		catalyst_offset_x_estados = 6
		catalyst_frame_x_requerido = 0
		return
	elif player.dir == player.isometric_dir[0]:
		catalyst_offset_x_estados = -6
		catalyst_frame_x_requerido = 0
		return
	elif player.dir == player.isometric_dir[3]:
		catalyst_offset_x_estados = -6
		catalyst_frame_x_requerido = 1

func sprite_change_catalyst() -> void:
	if catalyst_offset_x_estados == 6:
		if position.x <= 0:
			return
		frame_coords.x = catalyst_frame_x_requerido
	else:
		if position.x > 0:
			return
		frame_coords.x = catalyst_frame_x_requerido
