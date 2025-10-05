extends Control

func _ready() -> void:
	var bq := get_node("BtnQuad") as Button
	var bc := get_node("BtnCirc") as Button
	var bl := get_node("BtnL") as Button
	bq.pressed.connect(func(): get_tree().change_scene_to_file("res://scenes/Quadratica2D.tscn"))
	bc.pressed.connect(func(): get_tree().change_scene_to_file("res://scenes/Circulo2D.tscn"))
	bl.pressed.connect(func(): get_tree().change_scene_to_file("res://scenes/FormaL3D.tscn"))
