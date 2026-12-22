extends CharacterBody2D

@export var speed = 200 
#creation of the inventory for the different key to pickup
var inventory : Array[int] = []

#var list enum to see if the keys is in the inventory
var required_keys = [
	Key_data.Key_Type.GREEN,
	Key_data.Key_Type.RED,
	Key_data.Key_Type.BLUE,
	Key_data.Key_Type.BROWN,
	Key_data.Key_Type.GREY
]
#Signal send to main to process the information and return it 
signal four_keys_collected
#Signal send for the end cell to check if we have all the keys
signal complete_level
#Variable use for recognize if the four first keys were collected
var keys_condition: bool = false 
#Variable use for recognize if all of the keys were collected
var all_key_found: bool = false

func get_input():
	var input_direction = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	velocity = input_direction * speed


func _physics_process(_float) -> void:
	get_input()
	move_and_slide()

#Check the inventory to make sure that the key is in the inventory and make the signal 
func check_inventory():
	if inventory.has(Key_data.Key_Type.GREEN) and inventory.has(Key_data.Key_Type.RED) and inventory.has(Key_data.Key_Type.BLUE) and inventory.has(Key_data.Key_Type.BROWN):
		
		if not keys_condition:
			keys_condition = true
			four_keys_collected.emit()

func check_all_keys_found():
	all_key_found = true
	for key in required_keys:
			if not inventory.has(key):
				print("Take_all_the_keys")
				all_key_found = false
				break
				
	if  all_key_found == true:
		complete_level.emit()
