extends Area2D


# Link between the character and the func for recognize him 
func _ready():
	body_entered.connect(_on_area_2d_body_entered)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

#how to recognize the character when he met the item
func _on_area_2d_body_entered(body: Node2D):
	if body is CharacterBody2D: 
		print ("green")
	
	
