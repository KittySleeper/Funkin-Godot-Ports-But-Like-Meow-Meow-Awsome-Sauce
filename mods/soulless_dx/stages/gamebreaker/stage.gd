
extends Stage

var awsome_cam_zoom: Vector2 = Vector2.ONE * 0.65
var zoom_shit: float = awsome_cam_zoom.x / 0.45
var opponent_strums:Strumline2D

var camera_zooms_hehe:Array[Vector2] = [Vector2.ONE * 0.65, Vector2.ONE * 0.5]

func _ready_post() -> void:
	opponent_strums = game.hud_layer.get_child(0).get_node("OpponentStrumline2D")
	opponent_strums.notes_spawn_window = 6.5
	opponent_strums.rotation_degrees = 90.0
	opponent_strums.position = Vector2(1220, 450)
	opponent_strums.reparent(game)
	
func _on_event_hit(_event: EventData) -> void:
	if _event.name == "Camera Pan":
		if _event.data.get(&"side", "opponent") == "player":
			awsome_cam_zoom = camera_zooms_hehe[1]
		else:
			awsome_cam_zoom = camera_zooms_hehe[0]

		camera.zoom_target = awsome_cam_zoom


func _process(delta: float) -> void:
	zoom_shit = lerpf(
		zoom_shit,
		awsome_cam_zoom.x / 0.45,
		FunkinUtils.lerp_weight(delta, 3.0 * camera.zoom_lerp_speed)
	)

	var base_position := Vector2(
		(1350.0 * (zoom_shit - 0.45)) - 775.0,
		(450.0 * zoom_shit) + 1550.0
	)

	var depth := inverse_lerp(
		0.5 / 0.45,
		0.65 / 0.45,
		zoom_shit
	)

	var scale_factor := lerpf(1.45, 1.8, depth)
	game.player.position = base_position
	game.player.scale = Vector2.ONE * scale_factor
