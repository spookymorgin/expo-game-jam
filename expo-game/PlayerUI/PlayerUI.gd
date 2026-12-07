extends PanelContainer
class_name PlayerUi
@onready var score_ui: Label = $VBoxContainer/ScoreUI

var score: int = 0


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	GameManager.score_updated.connect(_on_score_updated)
	_on_score_updated(GameManager.score)
	
func _on_score_updated(new_score: int) -> void:
	score_ui.text = "Score: " + str(new_score)
	#update_score(1)

func update_score(delta_score):
	score += delta_score
	score_ui.text = str(score)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
