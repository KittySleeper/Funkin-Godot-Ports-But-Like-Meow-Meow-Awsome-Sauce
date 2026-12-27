extends FunkinScript

func _on_event_hit(event: EventData) -> void:
	if event.name != "Camera Modulo Change":
		return
		
	game.hud.bump_interval = event.data.values[0]
	game.hud.bump_amount = Vector2(event.data.values[1] / 33.3, event.data.values[1] / 33.3)
