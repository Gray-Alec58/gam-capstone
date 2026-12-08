extends Sprite2D


#Go back to Map scene
func _on_back_text_button_pressed() -> void:
	Clicksound.play()
	await get_tree().create_timer(2.5).timeout
	GlobalScript.go_back()

#When enclosure is built in build scene updates also in animal Stat scene
func _ready():
	update_enclosures()
	restore_enclosure_chickens()
	inventory_panel.hide()
	%AnimalStatPatch.hide()
	%ChickenSelectPopup.hide()

func update_enclosures():
	for i in range(1,5):
		var enclosure_id = "Enclosure" + str(i)
		var enclosure_node = get_node_or_null("%SmallEnclosure" + str(i))
		if enclosure_node != null:
			if GlobalScript.build_enclosure.has(enclosure_id):
				enclosure_node.visible = true
			else:
				enclosure_node.visible = false

func update_chicken_position():
	if GlobalScript.chicken_position.has("McChicken1"):
		%ChickenSprite.position = GlobalScript.chicken_position["McChicken1"]


#When small enclosure is pressed show inventory
#chicekn can be plced in enclosure
var enclosure_chickens = []
@export var chicken_icon_scene: PackedScene
@export var enclosure_chicken_scene: PackedScene
@onready var inventory_panel = $SceneContainer/AnimalInvPatch
@onready var chicken_grid = %ChickenContainer
@onready var scene_container = %SceneContainer
@onready var Clicksound = $Clicksound

func _on_small_enclosure_1_pressed() -> void:
	Clicksound.play()
	var enclosure_id = "SmallEnclosure1"
	if GlobalScript.enclosure_animal_type[enclosure_id] != "" and GlobalScript.enclosure_animal_type[enclosure_id] != "Chicken":
		print("This enclosure is chickens only")
		return
	open_animal_stats("SmallEnclosure1")
	GlobalScript.enclosure_animal_type[enclosure_id] = "Chicken"
	var chicken_id = GlobalScript.selected_chicken_id
	if chicken_id == -1:
		if GlobalScript.rescued_chickens.size() > 0:
			open_inventory()
		elif GlobalScript.enclosure_chickens[enclosure_id].size() > 0:
			open_animal_stats(enclosure_id)
		else:
			%AnimalStatPatch.hide()
			close_inventory()
		print("select a chicken first")
		return
	if chicken_id < 0 or chicken_id >= GlobalScript.rescued_chickens.size():
		print("invalid chicken id")
		return
	var chicken_name = GlobalScript.rescued_chickens[chicken_id]
	GlobalScript.enclosure_chickens["SmallEnclosure1"].append(chicken_name)
	add_chicken_to_enclosure(%SmallEnclosure1,GlobalScript.enclosure_chickens["SmallEnclosure1"].size() - 1)
	GlobalScript.rescued_chickens.remove_at(chicken_id)
	GlobalScript.selected_chicken_id = -1
	print(chicken_name, "placed in Plot")
	inventory_panel.hide()
	update_inventory()
	if GlobalScript.rescued_chickens.size() > 0:
		open_inventory()
	else:
		open_animal_stats(enclosure_id)


func _on_small_enclosure_2_pressed() -> void:
	Clicksound.play()
	var enclosure_id = "SmallEnclosure2"
	if GlobalScript.enclosure_animal_type[enclosure_id] != "" and GlobalScript.enclosure_animal_type[enclosure_id] != "Chicken":
		print("This enclosure is chickens only")
		return
	open_animal_stats("SmallEnclosure2")
	var chicken_id = GlobalScript.selected_chicken_id
	if chicken_id == -1:
		if GlobalScript.rescued_chickens.size() > 0:
			open_inventory()
		elif GlobalScript.enclosure_chickens[enclosure_id].size() > 0:
			open_animal_stats(enclosure_id)
		else:
			%AnimalStatPatch.hide()
			close_inventory()
		print("select a chicken first")
		return
	if chicken_id < 0 or chicken_id >= GlobalScript.rescued_chickens.size():
		print("invalid chicken id")
		return
	var chicken_name = GlobalScript.rescued_chickens[chicken_id]
	GlobalScript.enclosure_chickens["SmallEnclosure2"].append(chicken_name)
	add_chicken_to_enclosure(%SmallEnclosure2,GlobalScript.enclosure_chickens["SmallEnclosure2"].size() - 1)
	GlobalScript.rescued_chickens.remove_at(chicken_id)
	GlobalScript.selected_chicken_id = -1
	print(chicken_name, "placed in Plot")
	inventory_panel.hide()
	update_inventory()
	if GlobalScript.rescued_chickens.size() > 0:
		open_inventory()
	else:
		open_animal_stats(enclosure_id)


func _on_small_enclosure_3_pressed() -> void:
	Clicksound.play()
	var enclosure_id = "SmallEnclosure3"
	if GlobalScript.enclosure_animal_type[enclosure_id] != "" and GlobalScript.enclosure_animal_type[enclosure_id] != "Chicken":
		print("This enclosure is chickens only")
		return
	open_animal_stats("SmallEnclosure3")
	var chicken_id = GlobalScript.selected_chicken_id
	if chicken_id == -1:
		if GlobalScript.rescued_chickens.size() > 0:
			open_inventory()
		elif GlobalScript.enclosure_chickens[enclosure_id].size() > 0:
			open_animal_stats(enclosure_id)
		else:
			%AnimalStatPatch.hide()
			close_inventory()
		print("select a chicken first")
		return
	if chicken_id < 0 or chicken_id >= GlobalScript.rescued_chickens.size():
		print("invalid chicken id")
		return
	var chicken_name = GlobalScript.rescued_chickens[chicken_id]
	GlobalScript.enclosure_chickens["SmallEnclosure3"].append(chicken_name)
	add_chicken_to_enclosure(%SmallEnclosure3,GlobalScript.enclosure_chickens["SmallEnclosure3"].size() - 1)
	GlobalScript.rescued_chickens.remove_at(chicken_id)
	GlobalScript.selected_chicken_id = -1
	print(chicken_name, "placed in Plot")
	inventory_panel.hide()
	update_inventory()
	if GlobalScript.rescued_chickens.size() > 0:
		open_inventory()
	else:
		open_animal_stats(enclosure_id)


func _on_small_enclosure_4_pressed() -> void:
	Clicksound.play()
	var enclosure_id = "SmallEnclosure4"
	if GlobalScript.enclosure_animal_type[enclosure_id] != "" and GlobalScript.enclosure_animal_type[enclosure_id] != "Chicken":
		print("This enclosure is chickens only")
		return
	open_animal_stats("SmallEnclosure4")
	var chicken_id = GlobalScript.selected_chicken_id
	if chicken_id == -1:
		if GlobalScript.rescued_chickens.size() > 0:
			open_inventory()
		elif GlobalScript.enclosure_chickens[enclosure_id].size() > 0:
			open_animal_stats(enclosure_id)
		else:
			%AnimalStatPatch.hide()
			close_inventory()
		print("select a chicken first")
		return
	if chicken_id < 0 or chicken_id >= GlobalScript.rescued_chickens.size():
		print("invalid chicken id")
		return
	var chicken_name = GlobalScript.rescued_chickens[chicken_id]
	GlobalScript.enclosure_chickens["SmallEnclosure4"].append(chicken_name)
	add_chicken_to_enclosure(%SmallEnclosure4,GlobalScript.enclosure_chickens["SmallEnclosure4"].size() - 1)
	GlobalScript.rescued_chickens.remove_at(chicken_id)
	GlobalScript.selected_chicken_id = -1
	print(chicken_name, "placed in Plot")
	inventory_panel.hide()
	update_inventory()
	if GlobalScript.rescued_chickens.size() > 0:
		open_inventory()
	else:
		open_animal_stats(enclosure_id)


func open_inventory():
	%AnimalStatPatch.hide()
	inventory_panel.show()
	update_inventory()
func close_inventory():
	inventory_panel.hide()

func update_inventory():
	for child in chicken_grid.get_children():
		child.queue_free()
	print("CHICKENS IN ARRAY: ", GlobalScript.rescued_chickens.size())
	for i in range(GlobalScript.rescued_chickens.size()):
		var icon = chicken_icon_scene.instantiate()
		chicken_grid.add_child(icon)
		icon.setup(i)
		icon.chicken_selected.connect(on_chicken_selected)
	print("ICONS CREATED: ", chicken_grid.get_child_count())

#Shows the chicken selected popup
func on_chicken_selected(chicken_name: String):
	%ChickenSelectPopup.show()
	%ChickenSelectText.text = chicken_name + " selected:\nClick on enclosure to place"

func restore_enclosure_chickens():
	for enclosure_name in GlobalScript.enclosure_chickens:
		var enclosure_node = get_node_or_null("%" + enclosure_name)
		if enclosure_node == null:
			continue
		var chickens = GlobalScript.enclosure_chickens[enclosure_name]
		for i in range(chickens.size()):
			var chicken = enclosure_chicken_scene.instantiate()
			chicken.setup(enclosure_node, i) 
			enclosure_node.add_child(chicken)
			chicken.visible = true

func add_chicken_to_enclosure(enclosure_node: Control, id:int):
	var chicken = enclosure_chicken_scene.instantiate()
	chicken.setup(enclosure_node, id)
	enclosure_node.add_child(chicken)
	chicken.visible = true
	%ChickenSelectPopup.hide()


@export var animal_stat_icon_scene: PackedScene
@onready var animal_stats_container = %AnimalStatContainer

func open_animal_stats(enclosure_id: String):
	var plot_number = enclosure_id.trim_prefix("SmallEnclosure")
	%PlotNumber.text = "Plot " + plot_number + " Animals"
	var chickens = GlobalScript.enclosure_chickens.get(enclosure_id, [])
	if chickens.size() >0:
		close_inventory()
		%AnimalStatPatch.show()
		update_animal_stats(enclosure_id)
	else:
		%AnimalStatPatch.hide()

func update_animal_stats(enclosure_id: String):
	for child in animal_stats_container.get_children():
		child.queue_free()
	var chickens = GlobalScript.enclosure_chickens.get(enclosure_id, [])
	for chicken_name in chickens:
		var animal_icon = animal_stat_icon_scene.instantiate()
		animal_stats_container.add_child(animal_icon)
		animal_icon.setup(chicken_name)
