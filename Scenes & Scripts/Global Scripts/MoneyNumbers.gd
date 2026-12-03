extends Node

signal gold_gained(amount:int)

var total_time: float = 0.0
#causes timer to constantly run despite scene changes
var timer_running: bool = false
var stream_start: bool = false
var random_int: int = 0
var donations: int = 0

func _process(delta):
	if timer_running:
		total_time+= delta
		gain_gold()

func start_timer() -> void:
	timer_running = true
	#print("timer started in global")

func gain_gold() -> int:
	if(total_time < 5):
		return 0
	random_int = randi_range(1, 5)
		#var random_int = 5
	donations = GlobalScript.total_animals * random_int
	GlobalScript.gold_increase(donations)
	total_time = 0.0
	print("Gold Gained: ", donations)
	gold_gained.emit(donations)
	return donations
		#display_moneyUI()
		#print("money gained")

#display money gained
func display_number(value: int, position: Vector2):
	#create new label to contain floating number
	var number = Label.new()
	#add label as a child
	#MoneyNumbers is autoload so label can exist independently of the current scene
	add_child(number)
	#convert int to text to be displayed
	number.text = str(value)
	#move lable to the position passed
	number.global_position = position
	
	#determiones drawing order
	#higher z_index causes number to appear in front
	number.z_index = 5
	
	#customize label settings
	number.label_settings = LabelSettings.new()
	number.label_settings.font = preload('uid://cg0sgnllbk1h7')
	number.label_settings.font_color = '#bd943c'
	number.label_settings.font_size = 64
	number.label_settings.outline_color = '3c2d0b'
	number.label_settings.outline_size = 28
	
	#wait for one frame to give Godot time to calculate size
	await get_tree().process_frame
	
	#change the pivot point to center of label
	#Label scales around pivot
	number.pivot_offset = number.size/2
	
	#create a tween to smoothly animate
	var tween = create_tween()
	tween.set_parallel(true) #allows multiple tween animations to run at once
	#moves number
	tween.tween_property(number, "position:y", number.position.y - 24, 0.25).set_ease(Tween.EASE_OUT)
	tween.tween_property(number, "position:y", number.position.y, 0.5).set_ease(Tween.EASE_IN).set_delay(0.25)
	tween.tween_property(number, "scale", Vector2.ZERO, 0.25).set_ease(Tween.EASE_IN).set_delay(0.5)
	
	#pause function until animations are finished
	await tween.finished
	#delete label when animation finished
	#removes node form scene tree
	number.queue_free()
