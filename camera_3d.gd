extends Camera3D

const SPEED = 0.185
const SPEEDBOOST = 3

func _ready() -> void:
	pass

func _process(_delta: float) -> void:
	position.x = Global.pos.x
	position.z = Global.pos.z
