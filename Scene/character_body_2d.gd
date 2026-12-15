extends CharacterBody2D

@export var speed = 200

#creation of the inventory for the different key to pickup
var inventory : Array[String] = []

func get_input():
	var input_direction = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	velocity = input_direction * speed


func _physics_process(_float) -> void:
	get_input()
	move_and_slide()
