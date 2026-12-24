class_name State_Walk extends State


@export var move_speed: float = 100.0
@onready var idle: State = $"../Idle"
@onready var attack: State = $"../Attack"


func Enter() -> void:
	player._update(player._getstate())
	pass


func Exit() -> void:
	pass



func Process(_delta : float) -> State:
	if player.direction == Vector2.ZERO:
		return idle
	
	player.velocity = player.direction * move_speed
	player._update(player._getstate())
	return null



func Physics(_delta : float) -> State:
	return null



func HandleInput(_event : InputEvent) -> State:
	if _event.is_action_pressed("attack"):
		return attack
	return null
