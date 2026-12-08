extends Control

@onready var Clicksound = $Clicksound 

func _on_build_text_b_pressed() -> void:
	Clicksound.play()
	GlobalScript.open_scene("uid://crgu1urlvakw4")

func _on_exit_window_button_pressed() -> void:
	Clicksound.play()
	await get_tree().create_timer(.5).timeout
	GlobalComputerScript.close_window()


func _on_upgrade_text_b_pressed() -> void:
	Clicksound.play()
