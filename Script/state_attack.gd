class_name State_Attack extends State
var attacking : bool = false
@onready var walk: State = $"../Walk"
@onready var idle: State = $"../Idle"
@onready var animated_sprite_2d: AnimatedSprite2D = $"../../AnimatedSprite2D"

func _ready() -> void:
	animated_sprite_2d.animation_finished.connect(_on_animation_finished)

func Enter() -> void:
	attacking = true
	player.velocity = Vector2.ZERO

	var facing := player.last_dire
	if player.direction != Vector2.ZERO:
		facing = player._getstate()
		player.last_dire = facing

	animated_sprite_2d.play(_get_attack_animation(facing))


func Exit() -> void:
	pass



func Process(_delta : float) -> State:
	player.velocity = Vector2.ZERO
	if attacking == false:
		if player.direction == Vector2.ZERO:
			return idle
		else:
			return walk
	return null



func Physics(_delta : float) -> State:
	return null



func HandleInput(_event : InputEvent) -> State:
	return null

func _get_attack_animation(facing: String) -> String:
	match facing:
		"down_right", "up_right":
			return "attack_right"
		"down_left", "up_left":
			return "attack_left"
		"up":
			return "attack_up"
		_:
			return "attack_down"


func _on_animation_finished() -> void:
	if animated_sprite_2d.animation.begins_with("attack_"):
		attacking = false
