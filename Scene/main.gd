extends Node2D
#Call my characterBody2D
@onready var character = get_node("CharacterBody2D")
#Call my GreyKey
@onready var grey_key = get_node("GreyKey")

# Called when the node enters the scene tree for the first time.
func _ready():
	character.all_keys_collected.connect(grey_key.secret_item)

	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
