extends Node2D

#player varaibles

@export var speed = 400
var screenSize 

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print("in jumper ready")
	screenSize = get_viewport_rect().size


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	# move left and right 
	#var velocity = Vector2.ZERO
	#
	#if Input.is_action_pressed("left"):
		#velocity.x -= 1
	#if Input.is_action_pressed("right"):
		#velocity.x += 1
	#
	#
	##we do not want the character to move faster diagonally - not sure if i need this TODO
	#if velocity.length() > 0:
		#velocity = velocity.normalized() * speed
	#
	#position += velocity * delta
	#position = position.clamp(Vector2.ZERO, screenSize)
	#self.position = position
		
