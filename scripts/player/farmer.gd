extends CharacterBody2D
class_name Jugador
#region VARIABLES DE NODOS
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var catalyst: Sprite2D = $Catalyst
#endregion
#region VARIABLES DE CONTROL DE ANIMACIÓN
var animation_speed: float = 0.5
#endregion
#region VARIABLES DE DIRECCIÓN
var dir: Vector2
var last_dir: Vector2 = Vector2(0.4*2, 0.4)
const isometric_dir: Array = [
	Vector2(0.4*2, 0.4),  #Derecha/Abajo
	Vector2(-0.4*2, 0.4), #Izquierda/Abajo
	Vector2(0.4*2, -0.4), #Derecha/Arriba
	Vector2(-0.4*2, -0.4) #Izquierda/Arriba
]
#endregion
#region VARIABLES DE VELOCIDAD
var speed: int = 45
var last_vel: Vector2
#endregion
#region VARIABLES DE INVENTARIO
@export var semillas_inventario: Array = [
	["Nabo", 0],
	["Papa", 0],
	["Rabano", 0],
	["Durazno", 0],
	["Zanahoria", 0],
	["Lechuga", 0],
]
#endregion
var area_hitbox: Rect2
var global_pos_anterior: Vector2


func _ready() -> void:
	animation_player.active = true
	animation_player.play("diagonal_abajo")
	visible = true

func _process(_delta: float) -> void:
	actualizar_last_dir()
	sprint()
	flip()
	animation_update()

func _physics_process(_delta: float) -> void:
	dir = get_iso_axis_input()
	
	if global_position != global_pos_anterior:
		area_hitbox = Rect2(global_position + Vector2(-2, -2), Vector2(4, 4))
		global_pos_anterior = global_position
	
	movement()
	move_and_slide()

func add_item(id: int, num: int):
	semillas_inventario[id][1] += num

#region FUNCIONES DEL JUGADOR
func movement() -> void:
	if dir == Vector2.ZERO:
		velocity = Vector2.ZERO
		return
	velocity = dir * speed

func animation_update() -> void:
	if Input.is_action_just_released("arriba") || Input.is_action_just_released("izquierda"):
		animation_player.stop()
		animation_player.play("diagonal_arriba")
	elif Input.is_action_just_released("abajo") || Input.is_action_just_released("derecha"):
		animation_player.stop()
		animation_player.play("diagonal_abajo")
	
	if is_going_right(Input) == false && is_going_up(Input) == false && is_going_left(Input) == false && is_going_down(Input) == false:
		return
	
	if (is_going_right(Input) && is_going_left(Input)) && is_going_up(Input):
		animation_player.play("caminar_diagonal_arriba", -1, animation_speed)
		return
	elif (is_going_right(Input) && is_going_left(Input)) && is_going_down(Input):
		animation_player.play("caminar_diagonal_abajo", -1, animation_speed)
		return
	
	if (is_going_right(Input) && is_going_left(Input)) || (is_going_up(Input) && is_going_down(Input)):
		animation_player.stop()
		animation_player.play("diagonal_abajo")
		return
	
	if is_going_right(Input) && is_going_down(Input):
		animation_player.play("caminar_diagonal_abajo", -1, animation_speed)
		return
	elif is_going_left(Input) && is_going_down(Input):
		animation_player.play("caminar_diagonal_abajo", -1, animation_speed)
		return
	elif is_going_right(Input) && is_going_up(Input):
		animation_player.play("caminar_diagonal_arriba", -1, animation_speed)
		return
	elif is_going_left(Input) && is_going_up(Input):
		animation_player.play("caminar_diagonal_arriba", -1, animation_speed)
		return
	
	if is_going_right(Input):
		animation_player.play("caminar_diagonal_abajo", -1, animation_speed)
		return
	elif is_going_left(Input):
		animation_player.play("caminar_diagonal_arriba", -1, animation_speed)
		return
	elif is_going_down(Input):
		animation_player.play("caminar_diagonal_abajo", -1, animation_speed)
		return
	elif is_going_up(Input):
		animation_player.play("caminar_diagonal_arriba", -1, animation_speed)
		return

func sprint() -> void:
	if !Input.is_action_pressed("shift"):
		speed = 45
		animation_speed = 0.5
		return
	speed = 45 * 2
	animation_speed = 0.5*2

func flip() -> void:
	sprite_2d.flip_h = last_dir.x < 0

func get_iso_axis_input() -> Vector2:
	var input_x: float = Input.get_action_strength("derecha") - Input.get_action_strength("izquierda")
	var input_y: float = Input.get_action_strength("abajo") - Input.get_action_strength("arriba")
	
	if input_x == 0 && input_y == 0:
		return Vector2.ZERO
	
	if is_going_right(input_x) && is_going_down(input_y):
		return isometric_dir[0]
	elif is_going_left(input_x) && is_going_down(input_y):
		return isometric_dir[1]
	elif is_going_right(input_x) && is_going_up(input_y):
		return isometric_dir[2]
	elif is_going_left(input_x) && is_going_up(input_y):
		return isometric_dir[3]
	
	if is_going_right(input_x):
		return isometric_dir[0]
	elif is_going_left(input_x):
		return isometric_dir[3]
	elif is_going_down(input_y):
		return isometric_dir[1]
	elif is_going_up(input_y):
		return isometric_dir[2]
	
	return Vector2.ZERO

func actualizar_last_dir() -> void:
	if dir == Vector2.ZERO:
		return
	last_dir = dir

func is_going_left(axis) -> bool:
	if axis is Vector2:
		return axis.x < 0
	elif axis is float:
		return axis < 0
	elif axis is Input:
		return axis.is_action_pressed("izquierda")
	return false

func is_going_right(axis) -> bool:
	if axis is Vector2:
		return axis.x > 0
	elif axis is float:
		return axis > 0
	elif axis is Input:
		return axis.is_action_pressed("derecha")
	return false

func is_going_up(axis) -> bool:
	if axis is Vector2:
		return axis.y < 0
	elif axis is float:
		return axis < 0
	elif axis is Input:
		return axis.is_action_pressed("arriba")
	return false

func is_going_down(axis) -> bool:
	if axis is Vector2:
		return axis.y > 0
	elif axis is float:
		return axis > 0
	elif axis is Input:
		return axis.is_action_pressed("abajo")
	return false
#endregion
