extends CharacterBody2D

#player varaibles

@export var speed = 400
var screenSize 
#TODO make this global
var jump = -10000
var test = true

@onready var gravity_sys = ProjectSettings.get_setting("physics/2d/default_gravity")


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print("in jumper ready")
	screenSize = get_viewport_rect().size


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	# move left and right 
	
	
func _physics_process(delta: float) -> void:
	var velocity = Vector2.ZERO
		
	move_and_slide()
	
		
	if Input.is_action_pressed("left"):
		velocity.x -= 1
	if Input.is_action_pressed("right"):
		velocity.x += 1
	if velocity.length() > 0:
		velocity = velocity.normalized() * speed
		
	if test:
		for i in get_slide_collision_count():
			#var collision = get_slide_collision(i)
			#print("I collided with ", collision.get_collider().name)
			print("jump val: ", jump, "col: number: ", i)
			velocity.y += jump
			#test = false
		#if test == false:
			#velocity.y += jump
		#check if collided object is below me if so, jump - if not i dont touch TODO
	#if Input.is_action_pressed("jump"):
		#print("jump val: ", jump)
		#velocity.y += jump
	
	#we do not want the character to move faster diagonally - not sure if i need this TODO
	velocity.y += gravity_sys * delta
	
	position += velocity * delta
	#not working TODO
	#position = position.clamp(Vector2.ZERO, screenSize)
	self.position = position
