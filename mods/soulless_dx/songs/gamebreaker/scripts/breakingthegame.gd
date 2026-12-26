extends FunkinScript

@onready var dx2: Character = $dx2
@onready var dx3: Character = $dx3

var player_strums:Strumline2D
var stupidCamBop: bool = false

func _ready_post() -> void:
	player_strums = game.hud_layer.get_child(0).get_node("PlayerStrumline2D")
	
	for dx: Character in [dx2, dx3]:
		dx.strumline = opponent.strumline
		dx.target_strumline_id = opponent.target_strumline_id


func _on_step_hit(step: int) -> void:
	print(step)
	
	match step:
		284:
			var epic_tween:Tween = create_tween().set_parallel(true)
			
			for bg_part: String in ["Sky", "Bushes"]:
				epic_tween.tween_property(stage.get_node(bg_part), "modulate", Color.hex(0xFFdb7c76), 1.25)
				
		300:
			opponent.hide()
			dx2.show()
			
		559:
			stupidCamBop = true
			
		813:
			stupidCamBop = false
			
			dx2.hide()
			dx3.show()
			opponent.camera_offset.global_position = dx3.camera_offset.global_position
			
			game.stage.camera_zooms_hehe[0] = Vector2.ONE * 0.35
			
	if stupidCamBop:
		if step % 4 == 0:
			var tweener:Tween = create_tween().set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN)
			tweener.tween_property(player_strums, "position:y", 115, 0.2)
		if step % 4 == 2:
			var tweener:Tween = create_tween().set_trans(Tween.TRANS_CIRC).set_ease(Tween.EASE_OUT)
			tweener.tween_property(player_strums, "position:y", 100, 0.2)


var camBopLeft: bool = true

func _on_beat_hit(beat: int) -> void :
	if stupidCamBop:
		if beat % 4 == 0:
			camBopLeft = !camBopLeft
			
			if camBopLeft:
				player_strums.rotation_degrees = -5.25
			else:
				player_strums.rotation_degrees = 5.25
			
			var tweener:Tween = create_tween().set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN_OUT)
			tweener.tween_property(player_strums, "rotation_degrees", 0, 0.5)
