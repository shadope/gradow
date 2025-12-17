extends Node2D

#preloads
@export var jumperScene : PackedScene 


#level vars

@onready var jumper


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	jumper = jumperScene.instantiate()
	self.add_child(jumper)
	jumper.global_position = Vector2(575,400)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
