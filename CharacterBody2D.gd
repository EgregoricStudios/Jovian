extends CharacterBody2D

signal hit

@export var speed = 400  # speed, which you can change here, or you can change it in the inspector panel of the Player node.

var screen_size # I don't actually know what var screen_size does but things break if it isn't there.

func start(pos):
	position = pos
	show()
	$CollisionShape2D.disabled = false

func _ready(): # Called when the node enters the scene tree for the first time.
	screen_size = get_viewport_rect().size

func _process(delta): # Called every frame. 'delta' is the elapsed time since the previous frame.
	var aim_dir = Vector2(Input.get_axis("aim_left", "aim_right"), Input.get_axis("aim_up", "aim_down")) # Causes the entity to look in the direction that the aim stick is held
	if aim_dir != Vector2.ZERO:
		rotation = lerp_angle(rotation, aim_dir.angle(), 0.5)
	# movement directions and velocity- do not edit values here, rather, modify the var "speed"

func _physics_process(delta):
	var direction = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	velocity = direction * speed
	move_and_slide()
	position.x = clamp(position.x, 0, screen_size.x)
	position.y = clamp(position.y, 0, screen_size.y)
#func _physics_process(delta):
#	var move_input = Vector2(Input.get_axis("move_down", "move_up"), Input.get_axis("move_right", "move_left"))
#	velocity = transform.x * move_input * speed
#	position.x = clamp(position.x, 0, screen_size.x)
#	position.y = clamp(position.y, 0, screen_size.y)
#	move_and_slide()

func _on_automatic_pistol_pickupautomaticpistol():
	pass # Replace with function body.


#func _process(delta): # Called every frame. 'delta' is the elapsed time since the previous frame.
#	var aim_dir = Vector2(Input.get_axis("aim_left", "aim_right"), Input.get_axis("aim_up", "aim_down")) # Causes the entity to look in the direction that the aim stick is held
#	if aim_dir != Vector2.ZERO:
#		rotation = lerp_angle(rotation, aim_dir.angle(), 0.5)
#	# movement directions and velocity- do not edit values here, rather, modify the var "speed"
#	var velocity = Vector2.ZERO
#	if Input.is_action_pressed("move_right"):
#		velocity.x += 1
#	if Input.is_action_pressed("move_left"):
#		velocity.x -= 1
#	if Input.is_action_pressed("move_up"):
#		velocity.y -= 1
#	if Input.is_action_pressed("move_down"):
#		velocity.y += 1
#	if velocity.length() > 0:
#		velocity = velocity.normalized() * speed
#	position += velocity * delta
#	position.x = clamp(position.x, 0, screen_size.x)
#	position.y = clamp(position.y, 0, screen_size.y)
#	get_input() # prerequisite for mouselook
