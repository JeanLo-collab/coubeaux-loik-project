extends Node2D
#Call my characterBody2D
@onready var character = get_node("CharacterBody2D")
#Call my GreyKey
@onready var grey_key = get_node("GreyKey")
#call my Endcell
@onready var end_cell = get_node("Endcell")

# Called when the node enters the scene tree for the first time.
#1 Call the four keys to make visible the grey key
#2 call complete level to make the verification
#3 call the contact of body and end cell for calling check all keys found
func _ready():
	character.four_keys_collected.connect(grey_key.secret_item)
	character.complete_level.connect(end_cell.end_of_the_game)
	end_cell.body_touch_end_cell.connect(character.check_all_keys_found)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
