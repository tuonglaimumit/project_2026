class_name Player extends CharacterBody2D


var direction : Vector2 = Vector2.ZERO
var last_dire: String = "down"
const DIRECTIONS := ["down_right", "down", "down_left", "up_left", "up", "up_right"]
@onready var animation: AnimatedSprite2D = $AnimatedSprite2D
@onready var state_machine: StateMachine = $StateMachine

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	state_machine.Initialize(self)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta) -> void:
	
	direction.x = Input.get_action_strength("right") - Input.get_action_strength("left")
	direction.y = Input.get_action_strength("down") - Input.get_action_strength("up")
	pass


func _physics_process(delta) -> void:
	move_and_slide()
	

func _update( state : String ) -> void:
	
	if direction == Vector2.ZERO:
		animation.play("idle" + "_" + last_dire)
	else :
		state = _getstate()
		last_dire = state
		animation.play("walk" + "_" + state)
	

func _getstate() -> String:
	var angle : float = fposmod(rad_to_deg(direction.angle()), 360.0)
	var index : int = int(angle / 60.0) % 6
	return DIRECTIONS[index]
