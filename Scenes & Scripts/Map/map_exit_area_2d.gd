extends Area2D

@onready var Clicksound = $Clicksound

func _on_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		#Clicksound.play()
		#await get_tree().create_timer(0.5).timeout
		GlobalScript.open_scene("uid://crgu1urlvakw4") #office scene
