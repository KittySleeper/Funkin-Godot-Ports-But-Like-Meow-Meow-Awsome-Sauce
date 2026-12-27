extends FunkinScript

@onready var color_rect: ColorRect = $canvas_layer/color_rect

func _on_event_hit(event: EventData) -> void:
	if event.name != "Camera Flash":
		return
				
	color_rect.color = flx_color_to_godot(event.data.values[1])
	create_tween().tween_property(color_rect, "color:a", 0, event.data.values[2] * (Conductor.instance.step_delta / 1))

func flx_color_to_godot(color: int) -> Color:
	var value = color & 0xFFFFFFFF

	return Color(
		((value >> 16) & 0xFF) / 255.0,
		((value >> 8) & 0xFF) / 255.0,
		(value & 0xFF) / 255.0,
		((value >> 24) & 0xFF) / 255.0
	)
