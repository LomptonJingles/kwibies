extends State
class_name KwibbieEgg

@export var kwib: CharacterBody2D
var hatch_time: int = 500
var mouse_over : bool
var mousePos : Vector2 = Vector2.ZERO
var difference : Vector2

func Enter() -> void:
	kwib.mouse_entered.connect(_on_mouse_entered)
	kwib.mouse_exited.connect(_on_mouse_exited)
	
func Update(delta: float) -> void:
	pass
	
func Physics_Update(delta: float) -> void:
	difference = mousePos - kwib.get_global_mouse_position()
	
	
	if Input.is_action_pressed("grab") and mouse_over and difference != Vector2.ZERO:
		kwib.global_position -= difference
	
	
	mousePos = kwib.get_global_mouse_position()

func Exit() -> void:
	pass

# allows the egg to be picked up whenever the mouse is over it
func _on_mouse_entered() -> void:
	print("mouse entered")
	mouse_over = true

# disallows the egg from being picked up when the cursor is no longer over it
func _on_mouse_exited() -> void:
	print("mouse exited")
	mouse_over = false
