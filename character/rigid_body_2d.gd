extends CharacterBody2D

var jumpForce = 80.0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
		pass

func _physics_process(delta: float) -> void:
	var collision = move_and_collide()
	pass
#
#func _if_on_platform(body: Node2D) -> void:
	#if body.is_in_group("platforms"):
		
