extends Control

func _on_close_menu_button_pressed() -> void:
	%MenuButton.visible = false

func _on_exit_button_pressed() -> void:
	get_tree().quit()
