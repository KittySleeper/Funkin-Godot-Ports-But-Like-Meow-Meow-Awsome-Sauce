extends FunkinScript

func _on_event_hit(event: EventData) -> void:	
	if event.name != "Camera Position":
		return
	
	var pos_event_tween: Tween = create_tween()
	var ease_string: String = str(event.data.values[4]) + str(event.data.values[5])
	
	if event.data.values[4] == "CLASSIC":
		pos_event_tween.set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_CIRC)
	else:
		pos_event_tween.set_ease(
			FunkinUtils.get_ease_from_str(ease_string)
		)
		
		pos_event_tween.set_trans(
			FunkinUtils.get_trans_from_str(ease_string)
		)
	
	var camPos := Vector2(event.data.values[0], event.data.values[1])
	
	if game.instance.stage.name == "shucks": # ik having a hardcoded offset is dumb asf but idrc
		camPos += Vector2(-352, 235)
	
	if event.data.values[6]:
		camPos = camera.position + camPos
	
	if not event.data.values[2]:
		camera.position = camPos
	else:
		pos_event_tween.tween_property(camera, "position", camPos, event.data.values[3] * (Conductor.instance.step_delta / 1))
		
	camera.position_target = camPos
