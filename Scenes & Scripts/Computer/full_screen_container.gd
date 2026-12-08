extends MarginContainer

func _ready() -> void:
	GlobalComputerScript.reserach_window1 = %"Research Window 1"
	GlobalComputerScript.research_window2 = %"Research Window 2"
	GlobalComputerScript.rescue_window = %"Rescue Window"
	GlobalComputerScript.expand_window = %"Expand Window"
	GlobalComputerScript.fundraise_window = %"Fundraise Window"

#reserach button reveals the reserach window
#sets visability of other windows to false
func _on_research_texture_button_pressed() -> void:
	GlobalComputerScript.research2_visble()
#rescue button reveals the rescue window
#sets visability of other windows to false
func _on_rescue_texture_button_pressed() -> void:
	GlobalComputerScript.rescue_visble()
#build or expand button reveals the build window
#sets visability of other windows to false
func _on_build_texture_button_pressed() -> void:
	GlobalComputerScript.expand_visble()
#fundraise button reveals the fundraise window
#sets visability of other windows to false
func _on_fundraise_texture_button_pressed() -> void:
	GlobalComputerScript.fundraise_visble()
