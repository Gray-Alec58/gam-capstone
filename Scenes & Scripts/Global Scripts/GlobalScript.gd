extends Node

#creating variables for reasearch points based on button clicks
var points: int = 0
func add_points() -> void:
	points += 1

#gets total animals
var total_animals: int = 0
func get_total_animals():
	total_animals+=1

#tracking animals being unlocked
signal chicken_unlocked_changed
signal chicken_visible
var total_chickens: int = 0
var chicken_unlocked: bool = false
func unlock_chicken() -> void: 
	chicken_unlocked = true
	chicken_unlocked_changed.emit() #sends signal that change has happened
	#automative updates bool
func get_total_chicken(): #called when animal is bought
	total_chickens+=1
	chicken_visible.emit()
	get_total_animals()

signal pig_unlocked_changed
signal pig_visible
var total_pigs: int = 0
var pig_unlocked: bool = false
func unlock_pig() -> void:
	pig_unlocked = true
	pig_unlocked_changed.emit()#sends signal that change has happened
	#automative updates bool
func get_total_pig():
	total_pigs+=1
	pig_visible.emit
	get_total_animals()

#for back button; going back to previous scene
var scene_history: Array[String] = []
func open_scene(path: String) -> void:
	var current = get_tree().current_scene
	if current != null:
		var current_path = current.scene_file_path
		if current_path != "":
			var current_uid = ResourceUID.path_to_uid(current_path)
			if current_uid != "":
				scene_history.append(current_uid)
	get_tree().change_scene_to_file(path)
func get_previous_scene_path() -> String:
	if scene_history.is_empty():
		return ""
	return scene_history.back()
func go_back() -> void:
	if scene_history.is_empty():
		return
	var previous_scene = scene_history.pop_back()
	get_tree().change_scene_to_file(previous_scene)

#money tracker
signal gold_changed
var gold: int = 300 #starting gold
func gold_decrease(x: int) -> void: #function to decrease gold by any amount given
	gold -= x
	gold_changed.emit()
func gold_increase(x: int) -> void: #function to increase gold by any amount given
	gold += x
	gold_changed.emit()

#checks if an enclosure is built so animal can be bought
#needs to be changed for each type of enlcousre 
var have_enclosure: bool = false
func built_enclosure() -> void:
	have_enclosure = true

#for keeping state of enclosure when built
var build_enclosure = {}

#for chicken appearing in inventory when rescued
var next_chicken_number: int = 1
var rescued_chickens = []
var selected_chicken_id = -1
func rescued_chicken():
	var chicken_name = "McChicken" + str(next_chicken_number)
	rescued_chickens.append(chicken_name)
	next_chicken_number += 1
	print("NEW CHICKEN: ", chicken_name)
func get_chicken_count():
	return rescued_chickens.size()
var chicken_position = {}

var enclosure_chickens = {
	"SmallEnclosure1":[],
	"SmallEnclosure2": [],
	"SmallEnclosure3": [],
	"SmallEnclosure4": []
}

var enclosure_animal_type = {
	"SmallEnclosure1": "",
	"SmallEnclosure2": "",
	"SmallEnclosure3": "",
	"SmallEnclosure4": ""
}
