extends Label

func _process(_delta: float) -> void:
	text = FunkinUtils.format_time(Conductor.instance.target_length - Conductor.instance.time)
