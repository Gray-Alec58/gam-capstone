extends MarginContainer

#creating variables for reasearch points based on button clicks

var clicks: int = 0
@export var animal_button_1: Button
@export var confirm_popup: NinePatchRect
@export var fact_popup: NinePatchRect
@onready var point_label: Label = %ResearchPointLabel
@onready var question_label: Label = %QuestionUI
@onready var animal_fact_label: Label = %AnimalFact

#exit button work
func _on_exit_window_button_pressed() -> void:
	GlobalComputerScript.close_window()


#variable to adjust needed research points to unlock animal
#base int big number to prevent accidental unlocking
var research_points: int = 100

#texture for animal 
var chicken_anim = load("uid://bretrdmr5jdo")
var pig_anim = load("uid://bhvbmu2ifpoj6")

#ready function for all custom functions created
func _ready() -> void:
	#makes text for popup adjustable for animal being unlocked
	question_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	question_label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	update_score()
	is_unlocked()

#updates research points based on the amount of button clicks
func update_score() -> void:
	point_label.text = "Research Points: " + str(GlobalScript.points)
#when the research button is clicked, it updates the click score then calles update_score()
func _on_research_point_tex_b_pressed() -> void:
	clicks+=1
	if (clicks == 10): #threshold for research points
		GlobalScript.add_points()
		clicks = 0 #resets clicks to 0 to loop through 10 clickes
		update_score()

#on animal button click for chicken, ask user if they want to unlock the button
func _on_animal_button_1_pressed() -> void:
	question_label.text = "Unlock Chicken (5 Research Points)"
	animal_fact_label.text = "Studies show that young chicks can demonstrate basic arithmetic and understand mental number lines."
	research_points = 5 #chagnes research point requirement
	if (GlobalScript.chicken_unlocked == false):
		confirm_popup.visible = true
		fact_popup.visible = false
	if(GlobalScript.chicken_unlocked == true):
		confirm_popup.visible = false
		fact_popup.visible = true
	%AnimalPic.sprite_frames = chicken_anim #changes aniaml fact sprite to correct animal
	%AnimalPic.play("Idle")

func _on_animal_button_2_pressed() -> void:
	question_label.text = "Unlock Pig (10 Research Points)"
	animal_fact_label.text = "Pigs are widely considered smarter than dogs, human toddlers, and some primates."
	research_points = 10 #chagnes research point requirement
	if (GlobalScript.pig_unlocked == false):
		confirm_popup.visible = true
		fact_popup.visible = false
	if(GlobalScript.pig_unlocked == true):
		confirm_popup.visible = false
		fact_popup.visible = true
	%AnimalPic.sprite_frames = pig_anim #changes aniaml fact sprite to correct animal
	%AnimalPic.play("Pig(Idle)")

func _on_yes_button_pressed() -> void:
	if(GlobalScript.points >= research_points): 
		if(research_points == 5): #unlocks chicken
			GlobalScript.unlock_chicken()
			animal_button_1.icon = null
		if(research_points == 10): #unlocks pig
			GlobalScript.unlock_pig()
			%AnimalButton2.icon = null
		GlobalScript.points -= research_points
		point_label.text = "Research Points: " + str(GlobalScript.points)
		confirm_popup.visible = false
	else:
		question_label.text = "Not Enough Research Points"
func _on_no_button_pressed() -> void:
	confirm_popup.visible = false

#gets rid of locked icon on research button(s)
func is_unlocked() -> void:
	if (GlobalScript.chicken_unlocked):
		animal_button_1.icon = null
	if (GlobalScript.pig_unlocked):
		%AnimalButton2.icon = null
