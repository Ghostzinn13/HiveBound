extends Control

var click: int = 1
var score: int = 0;
var click_cost: int = 10
var click_farm: int = 0
var farm_cost: int = 100
var honeyinject_cost: int = 1000
var honey_timer: float = 0.5

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Honey.text = str(score)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_texture_button_pressed() -> void:
	score += click
	$Honey.text = str(score)


func _on_upgrade_pressed() -> void:
	if score >= click_cost:
		click = click * 2
		score -= click_cost
		click_cost = click_cost * 5
		%Upgrade.text = str("x2 Clicks")
		$HBoxContainer/Upgrade/ClicksLabel.text = str(click_cost)
		$Honey.text = str(score)


func _on_auto_upgrade_pressed() -> void:
	if score >= farm_cost:
		%FarmTimer.start()
		if click_farm == 0:
			click_farm = 2
		else:
			click_farm = click_farm * 2
		score -= farm_cost
		farm_cost = farm_cost * 3
		%AutoUpgrade.text = str("Auto Honey")
		$HBoxContainer/AutoUpgrade/AutoLabel.text = str(farm_cost)
		$Honey.text = str(score)

func _on_farm_timer_timeout() -> void:
	score += click_farm
	$Honey.text = str(score)


func _on_honey_injection_pressed() -> void:
	if score >= honeyinject_cost:
		score -= honeyinject_cost
		%FarmTimer.wait_time -= honey_timer
		%FarmTimer.start()
	honeyinject_cost = honeyinject_cost * 4
	$HBoxContainer/HoneyInjection/HoneyInjectLabel.text = str(honeyinject_cost)
	$Honey.text = str(score)
