extends Control

func _on_farm_animal_text_b_pressed() -> void:
	GlobalComputerScript.research2_visble()

func _on_exit_window_button_pressed() -> void:
	GlobalComputerScript.close_window()
