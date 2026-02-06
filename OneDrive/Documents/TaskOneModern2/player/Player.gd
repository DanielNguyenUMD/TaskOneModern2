extends CharacterBody3D
var cursorVisible: bool = false

func _unhandled_input(event):
	if event is InputEventMouseMotion:
		rotation_degrees.y -= event.relative.x * 0.5
		%Camera3D.rotation_degrees.x -= event.relative.y * 0.2
		%Camera3D.rotation_degrees.x = clamp(%Camera3D.rotation_degrees.x, -80.0, 80.0)
	elif event.is_action_pressed("ui_cancel") and cursorVisible == false: #hide/unhide cursor, binded to esc
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
		cursorVisible = true
	elif event.is_action_pressed("ui_cancel") and cursorVisible == true:
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
		cursorVisible = false
		
func _physics_process(delta):
	const SPEED = 5.5
	
	var input_direction_2D = Input.get_vector(
		"move_left", "move_right", "move_forward", "move_backward"
	)
	
	var input_direction_3D = Vector3(
		input_direction_2D.x, 0.0, input_direction_2D.y
	)
	
	var direction = transform.basis * input_direction_3D

	velocity.x = direction.x * SPEED
	velocity.z = direction.z * SPEED
	
	move_and_slide()
		
		
func _ready():
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	
	
