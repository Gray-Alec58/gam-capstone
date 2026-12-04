extends TextureButton

@onready var Hover_Audio = $Background/MenuContainer/VBoxContainer/StartTextB/Hover_Audio
# Called when the node enters the scene tree for the first time.

	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
func _on_button_mouse_entered() -> void:
	Hover_Audio.play()
