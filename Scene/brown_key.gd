extends Area2D

#Define the name of the item in the inspector, useful for the inventory
@export var item_name: String = "BrownKey" 
#Define the speed of the area2D
@export var speed = 250
#Define the direction of the movement
@export var direction = Vector2(1,1).normalized()
# Link between the character and the func for recognize him 
func _ready():
	body_entered.connect(_on_area_2d_body_entered)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position += speed * direction * delta
	if position.y >= 300: 
		direction *= -1
	if position.x <=1000:
		direction *= -1

#how to recognize the character when he met the item
func _on_area_2d_body_entered(body: Node2D):
	if body is CharacterBody2D: 
		body.inventory.append(Key_data.Key_Type.BROWN)
		print("object found :", item_name)
		print ("inventory :", body.inventory) 
		print ("number :", body.inventory.size()) 
		body.check_inventory()
		queue_free()
