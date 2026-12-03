extends MarginContainer

@onready var chicken_rescue_window: NinePatchRect = %ChickenInfo
@onready var pig_rescue_window: NinePatchRect = %PigInfo
@onready var confirm_window: NinePatchRect = %ConfirmUI
@onready var question_label: Label = %QuestionLabel

func _on_exit_window_button_pressed() -> void:
	GlobalComputerScript.close_window()

func _ready() -> void:
	#updates rescue window to display available animals if they are unlocked
	GlobalScript.chicken_unlocked_changed.connect(display_rescue)
	GlobalScript.pig_unlocked_changed.connect(display_rescue)
	#GlobalScript.pig_unlocked_changed.connect(display_rescue)
	if (GlobalScript.total_chickens == 4):
		%AnimalInfoLabel.text = "Max Chickens"
		%YesButton.visible = false
	if (GlobalScript.total_pigs == 2):
		%AnimalInfoLabel.text = "Max Pigs"
		%YesButton.visible = false
	display_rescue()

#display_rescue checks for enclosure to be build before buying an animal
func display_rescue() -> void:
	if (GlobalScript.have_enclosure):
		%NeedEnclosureWindow.visible = false
		chicken_rescue_window.visible = GlobalScript.chicken_unlocked
		%ChickenAmount.text = str(GlobalScript.total_chickens) + "/4"
		pig_rescue_window.visible = GlobalScript.pig_unlocked
		%PigAmount.text = str(GlobalScript.total_pigs) + "/2"
	else:
		%NeedEnclosureWindow.visible = true
		chicken_rescue_window.visible = false

@onready var buy_chicken: bool = false
@onready var buy_pig: bool = false
func _on_buy_chicken_pressed() -> void:
	buy_chicken = true
	buy_pig = false
func _on_buy_pig_pressed() -> void:
	buy_chicken = false
	buy_pig = true

#needs to be adjusted based on what animal is being bought
func _on_buy_button_pressed() -> void:
	confirm_window.visible = false
	if buy_chicken:
		GlobalScript.gold_decrease(5) #chicken = 5, pig = 10
		GlobalScript.get_total_chicken()
		GlobalScript.rescued_chicken()
		%ChickenAmount.text = str(GlobalScript.total_chickens) + "/4"
	if buy_pig:
		GlobalScript.gold_decrease(10) #chicken = 5, pig = 10
		GlobalScript.get_total_pig()
		#GlobalScript.rescued_chicken()
		%PigAmount.text = str(GlobalScript.total_pigs) + "/2"
	
	queue_free()
	get_tree().change_scene_to_file("uid://dqx3xidf862li")
func _on_no_buy_button_pressed() -> void:
	confirm_window.visible = false
