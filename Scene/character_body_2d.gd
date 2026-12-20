extends CharacterBody2D

@export var speed = 200 
#creation of the inventory for the different key to pickup
var inventory : Array[String] = []

#Signal send to main to process the information and return it 
signal all_keys_collected
#Variable use for recognize if all the key were collected
var keys_condition: bool = false 

func get_input():
	var input_direction = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	velocity = input_direction * speed


func _physics_process(_float) -> void:
	get_input()
	move_and_slide()

#Check the inventory to make sure that the key is in the inventory and make the signal 
func check_inventory():
	if inventory.has("GreenKey") and inventory.has("RedKey") and inventory.has("BlueKey") and inventory.has("BrownKey"):
		
		if not keys_condition:
			keys_condition = true
			all_keys_collected.emit()
