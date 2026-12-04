extends Control

@onready var ClickOne = $Background/MenuContainer/VBoxContainer/StartTextB/ClickOne
#exit computer screen and return to the main lobby scene
func _on_exit_texture_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/office_scene.tscn")




func button_click_sound():
	ClickOne.play()
