extends Control

@onready var Clicksound = $Clicksound

func _on_farm_animal_text_b_pressed() -> void:
	Clicksound.play()
	GlobalComputerScript.research2_visble()

func _on_exit_window_button_pressed() -> void:
	Clicksound.play()
	GlobalComputerScript.close_window()
