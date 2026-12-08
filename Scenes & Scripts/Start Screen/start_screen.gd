extends Node2D

var change_scene = preload("uid://xh0dirwa0e74")

@onready var StartScreenAnim = $StartScreenAnim/AnimationPlayer
@onready var button =$Background/MenuContainer/VBoxContainer/StartTextB
@export var new_texture: Texture2D
@onready var Clicksound = $Clicksound
@onready var HoverSound = $Hoversound
@onready var Chcikscream = $Chickscream

func _ready():
	button.pressed.connect(_on_texture_button_pressed)


#takes player to main lobby or start of game
func _on_texture_button_pressed():
	Clicksound.play()
	Chcikscream.play()
	button.texture_normal = new_texture
	button.texture_hover = new_texture
	$StartScreenAnim.visible = true
	StartScreenAnim.play("StartChickenWalk")
	await get_tree().create_timer(1).timeout
	get_tree().change_scene_to_packed(change_scene)



#closes out of game application
func _on_exit_text_b_pressed() -> void:
	Clicksound.play()
	await get_tree().create_timer(0.5).timeout
	get_tree().quit()

func _on_start_text_b_mouse_entered() -> void:
	HoverSound.play() # Replace with function body.
