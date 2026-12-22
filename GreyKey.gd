extends Area2D

#Define the name of the item in the inspector, useful for the inventory
@export var item_name: String = "GreyKey" 

# Link between the character and the func for recognize him 
func _ready():
	body_entered.connect(_on_area_2d_body_entered)
	monitoring = false 

func secret_item():
	monitoring = true 
	visible = true 

	
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_area_2d_body_entered(body: Node2D):
	if body is CharacterBody2D: 
		body.inventory.append(Key_data.Key_Type.GREY)
		print("object found :", item_name)
		print ("inventory :", body.inventory) 
		print ("number :", body.inventory.size()) 
		queue_free()
		
