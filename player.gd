extends CharacterBody3D

var coll = "none"
const SPEED = 40
const JUMP_VELOCITY = 17
const SPEEDBOOST = 4
var Bullet = preload("bullet.tscn")
var Grenade = preload("grenade.tscn")
var rolling = 0
var momentum = Vector3.ZERO

func shoot():
	var b = Bullet.instantiate()
	add_sibling(b)
	b.position.x = position.x
	b.position.z = position.z
	
func grenade():
	var g = Grenade.instantiate()
	add_sibling(g)
	g.position.x = position.x
	g.position.z = position.z
	g.linear_velocity = Vector3(0, 10, -20.0)
	
func _process(_delta):
	for i in range(get_slide_collision_count()):
		var collision := get_slide_collision(i)
		if collision.get_position().x < position.x:
			coll = "left"
		else:
			coll = "right"
	if get_slide_collision_count() == 0:
		coll = "none"
	for child in get_children():
		pass #delete after a certain amount of time

func _physics_process(delta: float) -> void:
	
	if rolling == 0:
		if Input.is_action_just_pressed("2"):
			shoot()
		if Input.is_action_just_pressed("3"):
			grenade()
		if Input.is_action_just_pressed("4"):
			rolling = 40
	else:
		rolling -= 1
		rotate(Vector3(1, 0, 0), deg_to_rad(-18))
	if not is_on_floor():
		if coll == "none" or velocity.y > 0:
			velocity += get_gravity() * delta * 2.5
		else:
			velocity += get_gravity() * delta * 0.5

	if Input.is_action_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		
	if Input.is_action_pressed("jump") and is_on_wall_only():
		velocity.y = JUMP_VELOCITY
		if coll == "right":
			velocity.x -= JUMP_VELOCITY * 2
		elif coll == "left":
			velocity.x += JUMP_VELOCITY * 2

	var input_dir := Input.get_vector("left", "right", "forward", "backward")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction and Input.is_action_pressed("1"):
		velocity.x += direction.x * SPEED * SPEEDBOOST * delta
		velocity.z += direction.z * SPEED * SPEEDBOOST * delta
	elif direction:
		velocity.x += direction.x * SPEED * delta
		velocity.z += direction.z * SPEED * delta
	elif rolling == 0:
		velocity.x = 0.95 * velocity.x
		velocity.z = 0.95 * velocity.z

	move_and_slide()
	
	Global.pos.x = position.x
	Global.pos.z = position.z + 15
	Global.pos.y = position.y
