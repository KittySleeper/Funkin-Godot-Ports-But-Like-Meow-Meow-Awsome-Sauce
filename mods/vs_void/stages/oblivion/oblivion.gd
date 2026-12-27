extends Stage

@onready var neo_boppin: AnimatedSprite = $NeoBoppin/AnimatedSprite

func _on_beat_hit(_beat: int) -> void:
	neo_boppin.frame = 0
	neo_boppin.play("idle")
