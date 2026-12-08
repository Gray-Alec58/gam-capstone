extends Area2D

@onready var CompTransitionAnim = $ComputerTransitionAnim/AnimationPlayer
@onready var Clicksound = $"../Clicksound"

func _on_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		Clicksound.play()
		CompTransitionAnim.play("Fade_In")
		await get_tree().create_timer(0.5).timeout
		GlobalScript.open_scene("uid://dkkh4kltexgbk") #computer background
