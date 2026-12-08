extends Control

func _ready() -> void:
	GlobalScript.gold_changed.connect(display_gold)
	display_gold()

func display_gold() -> void:
	%GoldLabel.text = "GOLD : " + str(GlobalScript.gold)

#exit computer screen and return to the main lobby scene
func _on_exit_texture_button_pressed() -> void:
	click_sound.play()
	await get_tree().create_timer(0.5).timeout
	get_tree().change_scene_to_file("uid://xh0dirwa0e74") #office scene


@onready var click_sound = $ClickSound

func button_click_sound():
	$"../Click_sound".play()
