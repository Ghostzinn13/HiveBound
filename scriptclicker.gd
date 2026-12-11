extends Control

var click = 1
var score = 0;
var cost = 10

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
	if score >= cost:
		click = click * 2
		score -= cost
		cost = cost * 5
		%Upgrade.text = str("👆" + str(cost))
		$Honey.text = str(score)
