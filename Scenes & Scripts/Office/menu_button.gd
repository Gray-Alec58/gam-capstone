extends Control
@onready var Clicksound = $Clicksound

func _on_close_menu_button_pressed() -> void:
	Clicksound.play()
	%MenuButton.visible = false

func _on_exit_button_pressed() -> void:
	Clicksound.play()
	await get_tree().create_timer(0.5).timeout
	get_tree().quit()
