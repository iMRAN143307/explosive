extends Camera3D

const SPEED = 0.185
const SPEEDBOOST = 3
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var input_dir := Input.get_vector("left", "right", "forward", "backward")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction and Input.is_action_pressed("1"):
		position.x += direction.x * SPEED * SPEEDBOOST
		position.z += direction.z * SPEED * SPEEDBOOST
	elif direction:
		position.x += direction.x * SPEED
		position.z += direction.z * SPEED
