extends Node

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

func gain_gold() -> void:
	if(total_time > 5):
		random_int = randi_range(1, 5)
		#var random_int = 5
		donations = GlobalScript.total_animals * random_int
		GlobalScript.gold_increase(donations)
		total_time = 0.0
		#display_moneyUI()
		#print("money gained")

#display money gained
func display_number(value: int, position: Vector2):
	var number = Label.new()
	add_child(number)
	number.text = str(value)
	number.global_position = position
	
	#get_tree().current_scene.add_child(number)
	
	number.z_index = 5
	number.label_settings = LabelSettings.new()
	
	number.label_settings.font = preload('uid://cg0sgnllbk1h7')
	number.label_settings.font_color = '#bd943c'
	number.label_settings.font_size = 64
	number.label_settings.outline_color = '3c2d0b'
	number.label_settings.outline_size = 28
	
	#call_deferred("add_child", number)
	#add_child(number)
	await get_tree().process_frame
	
	#await number.resized
	#number.pivot_offset = Vector2(number.size / 2)
	number.pivot_offset = number.size/2
	
	#var tween = get_tree().create_tween()
	var start_y = number.position.y
	var tween = create_tween()
	tween.set_parallel(true)
	tween.tween_property(number, "position:y", number.position.y - 24, 0.25).set_ease(Tween.EASE_OUT)
	tween.tween_property(number, "position:y", number.position.y, 0.5).set_ease(Tween.EASE_IN).set_delay(0.25)
	tween.tween_property(number, "scale", Vector2.ZERO, 0.25).set_ease(Tween.EASE_IN).set_delay(0.5)
	
	await tween.finished
	number.queue_free()
	
#var money_counter
#func display_moneyUI() -> void:
#	MoneyNumbers.display_number(donations, money_counter.global_position)
