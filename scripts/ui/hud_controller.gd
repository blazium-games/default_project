extends Control

@onready var score_label: Label = $ScoreLabel
@onready var lives_label: Label = $LivesLabel
@onready var timer_label: Label = $TimerLabel

func _ready() -> void:
	_clamp_to_visible_rect()

func set_score(value: int) -> void:
	if score_label:
		score_label.text = "Score: %d" % value

func set_lives(value: int) -> void:
	if lives_label:
		lives_label.text = "Lives: %d" % value

func set_timer_text(text: String) -> void:
	if timer_label:
		timer_label.text = text

func _clamp_to_visible_rect() -> void:
	var rect := get_viewport().get_visible_rect()
	for label in [score_label, lives_label, timer_label]:
		if label == null:
			continue
		var r: Rect2 = label.get_global_rect()
		if not rect.encloses(r):
			label.position = label.position.clamp(Vector2.ZERO, rect.size - r.size)
