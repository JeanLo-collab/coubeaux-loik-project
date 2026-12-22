extends Area2D

signal body_touch_end_cell

# Called when the node enters the scene tree for the first time.
func _ready():
	body_entered.connect(_on_area_2d_body_entered)

	
func _on_area_2d_body_entered(body: Node2D):
	if body is CharacterBody2D:
		body_touch_end_cell.emit()


func end_of_the_game():
	get_tree().call_deferred("change_scene_to_file","res://Scene/end.tscn")
	print ("congrats you've finished")
	
