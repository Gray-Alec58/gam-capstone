extends Node2D

var change_scene = preload("uid://xh0dirwa0e74")

@onready var StartScreenAnim = $StartScreenAnim/AnimationPlayer
@onready var button =$Background/MenuContainer/VBoxContainer/StartTextB
@onready var Hover_Audio = $Background/MenuContainer/VBoxContainer/StartTextB/Hover_Audio
@onready var ClickOne = $Background/MenuContainer/VBoxContainer/StartTextB/ClickOne
@export var new_texture: Texture2D
@onready var Bad_Music_Overlay: = $"Background/Maggie Button/Bad_Music_Overlay"
@onready var ChickScream: = $"res://Audio/Sound effects/ChickScreamingUI.mp3"

func _ready():
	button.pressed.connect(_on_texture_button_pressed)



#takes player to main lobby or start of game
func _on_texture_button_pressed():
	button.texture_normal = new_texture
	button.texture_hover = new_texture
	ClickOne.play()
	$StartScreenAnim.visible = true
	StartScreenAnim.play("StartChickenWalk")
	
	await get_tree().create_timer(1).timeout
	get_tree().change_scene_to_packed(change_scene)



#closes out of game application
func _on_exit_text_b_pressed() -> void:
	ClickOne.play()
	await get_tree().create_timer(0.25).timeout
	get_tree().quit()
	
	
func _on_texture_button_hover() -> void:
	print("hover fired")
	Hover_Audio.play()


func _on_maggie_button_pressed() -> void:
	print("music man")
	Bad_Music_Overlay.play()
