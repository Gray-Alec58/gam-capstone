extends Node2D

var gold_donations: int = MoneyNumbers.gain_gold()

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#MoneyNumbers.money_counter = %DisplayMoneyGain
	#MoneyNumbers.gold_gained.connect(_on_gold_gained)
	if not MoneyNumbers.gold_gained.is_connected(_on_gold_gained):
		MoneyNumbers.gold_gained.connect(_on_gold_gained)

func _on_gold_gained(amount:int) -> void:
	print("Signal received: ", gold_donations)
	if amount > 0:
		MoneyNumbers.display_number(amount, %DisplayMoneyGain.global_position)
