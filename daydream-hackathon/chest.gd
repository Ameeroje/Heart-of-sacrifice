extends Area2D

@export var reward_value: int = 5        # how many dollars this chest gives
@export var sacrifice_type: String = ""  # "carry", "speed", "handsomeness", "whiteness"

signal chest_claimed(reward_value: int, sacrifice_type: String)

@onready var sprite: Sprite2D = $Sprite2D

func _ready() -> void:
	connect("body_entered", Callable(self, "_on_body_entered"))

func _on_body_entered(body):
	if body.is_in_group("Player"):
		# connect this chest to the player's handler
		self.chest_claimed.connect(body._on_chest_claimed)
		emit_signal("chest_claimed", reward_value, sacrifice_type)
		queue_free()
