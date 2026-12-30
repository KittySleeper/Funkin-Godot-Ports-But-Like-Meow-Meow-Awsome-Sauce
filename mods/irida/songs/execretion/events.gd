extends FunkinScript

var should_meow_meow_shake:bool = false
var og_meow_meow_pos_x:Array[float] = []

var fade_index:int = 0

var notes_hoppin_straight_dih_lowk:bool = false

@onready var poop1:Array[Node] = [game.stage.get_node("poop/floor")]
@onready var poop2:Array[Node] = [game.stage.get_node("poop/pdebris1/debris"), game.stage.get_node("poop/pdebris1_2/debris_2"), game.stage.get_node("poop/pdebris1_2/debris_3"), game.stage.get_node("poop/ppipe/pipe"), game.stage.get_node("poop/pplant/plant")]
@onready var poop3:Array[Node] = [game.stage.get_node("poop/pblock_1/block_1"),game.stage.get_node("poop/pblock_2/block_2")]
@onready var poop4:Array[Node] = [game.stage.get_node("poop/pbg/bg") ,game.stage.get_node("poop/pbg/light"), game.stage.get_node("poop/pcliff/cliff"), game.stage.get_node("poop/pcliff/waterfall_2")]

func _ready_post() -> void:
	$shittyshits/videos/intro.paused = true
	
	game.hud.health_bar.position.y += 720
	
	for obj: Node in [game.hud.opponent_strumline, game.hud.player_strumline, game.hud.time_label]:
		obj.position.y -= 720

func _process(_delta: float) -> void:
	if should_meow_meow_shake:
		var meow_index:int = 0
		
		for meow_meows: Node in [game.stage.get_node("normal/ppipe1/Pipe1"), game.stage.get_node("normal/parallax_2d/Pipe3"), game.stage.get_node("normal/nblock4/Block4"), game.stage.get_node("normal/nblock2/Block2"), game.stage.get_node("normal/nblock3/Block3"), game.stage.get_node("normal/nblock1/Block1"), game.stage.get_node("normal/ppipe2/Pipe2")]:
			meow_meows.position.x = og_meow_meow_pos_x[meow_index] + randf_range(-7.5, 7.5)
			meow_index += 1


func _on_beat_hit(beat: int) -> void:
	if notes_hoppin_straight_dih_lowk:
		for strum: Strumline2D in [game.hud.opponent_strumline, game.hud.player_strumline]:
			#var scroll_multiplier: float = 2.5 if beat % 2 == 0 else 3.5
#
			#var scroll_tween := create_tween()
			#scroll_tween.tween_property(
			#	game,
			#	"scroll_speed",
			#	scroll_multiplier,
			#	6 * (Conductor.instance.step_delta / 1)
			#).set_trans(Tween.TRANS_ELASTIC).set_ease(Tween.EASE_IN_OUT)
			
			var receptor_index: int = 0

			for receptor: Receptor2D in strum.receptors:
				var should_hop := (
					(beat % 2 == 0 and (receptor_index == 0 or receptor_index == 2))
					or
					(beat % 2 != 0 and (receptor_index == 1 or receptor_index == 3))
				)

				if should_hop:
					receptor.position.y += 15.0 if beat % 2 == 0 else -15.0

					create_tween().tween_property(
						receptor,
						"position:y",
						0.0,
						2.5 * Conductor.instance.step_delta
					).set_trans(Tween.TRANS_CIRC).set_ease(Tween.EASE_OUT)

				receptor_index += 1


func _on_step_hit(step: int) -> void:
	match step:
		1:
			$shittyshits/ColorRect.color.a = 0.0
			$shittyshits/videos/intro.paused = false
			
		128:
			$shittyshits/videos/intro.queue_free()
			
			for obj: Node in [game.hud.opponent_strumline, game.hud.player_strumline, game.hud.time_label]:
				create_tween().tween_property(obj, "position:y", obj.position.y + 720, 4 * (Conductor.instance.step_delta / 1)).set_trans(Tween.TRANS_EXPO).set_ease(Tween.EASE_OUT)
			
		255:
			create_tween().tween_property(game.hud.health_bar, "position:y", game.hud.health_bar.position.y - 720, 4 * (Conductor.instance.step_delta / 1)).set_trans(Tween.TRANS_EXPO).set_ease(Tween.EASE_OUT)

			for meow_meows: Node in [game.stage.get_node("normal/ppipe1/Pipe1"), game.stage.get_node("normal/parallax_2d/Pipe3"), game.stage.get_node("normal/nblock4/Block4"), game.stage.get_node("normal/nblock2/Block2"), game.stage.get_node("normal/nblock3/Block3"), game.stage.get_node("normal/nblock1/Block1"), game.stage.get_node("normal/ppipe2/Pipe2")]:
				og_meow_meow_pos_x.append(meow_meows.position.x)
				create_tween().tween_property(meow_meows, "position:y", meow_meows.position.y - 1280, 13.75).set_trans(Tween.TRANS_CIRC).set_ease(Tween.EASE_OUT)
				
			should_meow_meow_shake = true
			
			await get_tree().create_timer(13).timeout
			should_meow_meow_shake = false

		513:
			notes_hoppin_straight_dih_lowk = true
			
			var epic_tween := create_tween().set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN_OUT).set_parallel()
			epic_tween.tween_property(game.stage.get_node("normal/sun/sun"), "position:y", game.stage.get_node("normal/sun/sun").position.y - 1280, 15.2)
			epic_tween.tween_property(game.stage.get_node("normal/nbg/Bg"), "modulate", Color.WHITE, 15.2)
			
			epic_tween.tween_property(game.stage.get_node("post_processing/hsv_shader").material, "shader_parameter/brightness", 15.0, 12)
			epic_tween.tween_property(game.stage.get_node("post_processing/hsv_shader").material, "shader_parameter/saturation", 3.5, 12)
			epic_tween.tween_property(game.stage.get_node("post_processing/hsv_shader").material, "shader_parameter/contrast", -3.5, 12)
			
			epic_tween.tween_property(game.stage.get_node("post_processing/bloom").material, "shader_parameter/Intensity", 0.85, 12)
			
		784:
			notes_hoppin_straight_dih_lowk = false
			
			var awsome_tween := create_tween().set_trans(Tween.TRANS_EXPO).set_ease(Tween.EASE_OUT).set_parallel()

			var child_index: int = 0
			
			for child:Node in game.stage.get_node("normal").get_children():
				awsome_tween.tween_property(child, "position:y", 2560 if child_index >= 6 else -2560, 4 * (Conductor.instance.step_delta / 1))
				awsome_tween.tween_property(child, "modulate:a", 0, 4 * (Conductor.instance.step_delta / 1))
				child_index += 1

			var epic_tween := create_tween().set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN_OUT).set_parallel()
			
			epic_tween.tween_property(game.stage.get_node("post_processing/hsv_shader").material, "shader_parameter/brightness", -85.0, 8 * (Conductor.instance.step_delta / 1))
			epic_tween.tween_property(game.stage.get_node("post_processing/hsv_shader").material, "shader_parameter/saturation", 12.0, 8 * (Conductor.instance.step_delta / 1))
			epic_tween.tween_property(game.stage.get_node("post_processing/hsv_shader").material, "shader_parameter/contrast", 5.0, 8 * (Conductor.instance.step_delta / 1))
			
			epic_tween.tween_property(game.stage.get_node("post_processing/bloom").material, "shader_parameter/Intensity", -0.35, 8 * (Conductor.instance.step_delta / 1))

		793:
			game.stage.changePhase("poop")

			for i:Node in poop1 + poop2 + poop3 + poop4:
				if i is CanvasItem:
					i.material.set("shader_parameter/progress_f", 1.0)
		
		790:
			game.player.play_anim("scream", true, true)
		
		800:
			game.opponent.play_anim("laugh", true, true)
	
		876, 892, 908:
			game.stage.get_node("post_processing/hsv_shader").material.set("shader_parameter/brightness", -10.475)
			game.stage.get_node("post_processing/hsv_shader").material.set("shader_parameter/contrast", 5000.0)
			game.stage.get_node("post_processing/hsv_shader").material.set("shader_parameter/saturation", 500.0)
			game.stage.get_node("post_processing/hsv_shader").material.set("shader_parameter/hue", 0.0)

			for i:Node in poop1 + poop2 + poop3 + poop4:
				if i is CanvasItem:
					i.material.set("shader_parameter/progress_f", 1.0)
					
		864:
			game.stage.get_node("post_processing/hsv_shader").material.set("shader_parameter/brightness", -85)
			game.stage.get_node("post_processing/hsv_shader").material.set("shader_parameter/contrast", 12.0)
			game.stage.get_node("post_processing/hsv_shader").material.set("shader_parameter/saturation", 0.0)
			game.stage.get_node("post_processing/hsv_shader").material.set("shader_parameter/hue", 0.0)

			for i:Node in poop1:
				evil_fade_in(i)
		
		880:
			game.stage.get_node("post_processing/hsv_shader").material.set("shader_parameter/brightness", -85)
			game.stage.get_node("post_processing/hsv_shader").material.set("shader_parameter/contrast", 12.0)
			game.stage.get_node("post_processing/hsv_shader").material.set("shader_parameter/saturation", 0.0)
			game.stage.get_node("post_processing/hsv_shader").material.set("shader_parameter/hue", 0)

			for i:Node in poop1 + poop2:
				evil_fade_in(i)
		896:
			game.stage.get_node("post_processing/hsv_shader").material.set("shader_parameter/brightness", -85)
			game.stage.get_node("post_processing/hsv_shader").material.set("shader_parameter/contrast", 12.0)
			game.stage.get_node("post_processing/hsv_shader").material.set("shader_parameter/saturation", 0.0)
			game.stage.get_node("post_processing/hsv_shader").material.set("shader_parameter/hue", 0)

			for i:Node in poop1 + poop2 + poop3:
				evil_fade_in(i)
		
		912:
			game.stage.get_node("post_processing/hsv_shader").material.set("shader_parameter/brightness", -25.0)
			game.stage.get_node("post_processing/hsv_shader").material.set("shader_parameter/contrast", 75.0)
			game.stage.get_node("post_processing/hsv_shader").material.set("shader_parameter/saturation", -5.0)
			game.stage.get_node("post_processing/hsv_shader").material.set("shader_parameter/hue", -15.0)
			
			game.stage.get_node("post_processing/bloom").material.set("shader_parameter/Intensity", 0.75)


			for i:Node in poop1 + poop2 + poop3 + poop4:
				evil_fade_in(i)
				
			create_tween().tween_property($shittyshits/title_card, "modulate:a", 1, 8 * (Conductor.instance.step_delta / 1))
			
			await get_tree().create_timer(15 * (Conductor.instance.step_delta / 1), false).timeout
			create_tween().tween_property($shittyshits/title_card, "modulate:a", 0, 16 * (Conductor.instance.step_delta / 1))
			
		1104:			
			camera.position_lerps = false
			camera.zoom_target *= 2.15
			
			var epic_tween := create_tween().set_trans(Tween.TRANS_EXPO).set_ease(Tween.EASE_OUT).set_parallel()
			epic_tween.tween_property(camera, "position", game.player.camera_offset.global_position + Vector2(250, 50), 16 * (Conductor.instance.step_delta / 1))
			epic_tween.tween_property(camera, "zoom", camera.zoom_target, 16 * (Conductor.instance.step_delta / 1))
			
		1110:
			game.player.play_anim("ew", true, true)
			
		1120:
			camera.zoom_target *= 0.75
			
			var epic_tween := create_tween().set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_IN_OUT).set_parallel()
			epic_tween.tween_property(camera, "position", camera.position + Vector2(-585, -250), 16 * (Conductor.instance.step_delta / 1))
			epic_tween.tween_property(camera, "zoom", camera.zoom_target, 16 * (Conductor.instance.step_delta / 1))
		
		1245:
			camera.zoom_target = Vector2(0.4, 0.4)
			camera.position_target = game.opponent.camera_offset.global_position
			camera.position_lerps = true

			var epic_tween := create_tween().set_trans(Tween.TRANS_QUART).set_ease(Tween.EASE_IN_OUT).set_parallel()
			epic_tween.tween_property(camera, "position", game.opponent.camera_offset.global_position, 14 * (Conductor.instance.step_delta / 1))
			epic_tween.tween_property(camera, "zoom", camera.zoom_target, 14 * (Conductor.instance.step_delta / 1))

func evil_fade_in(ob:CanvasItem) -> void:
	ob.material.set("shader_parameter/progress_f",1.0)
	
	var t := create_tween().set_trans(Tween.TRANS_EXPO).set_ease(Tween.EASE_OUT).set_parallel()
	t.tween_property(ob.material, "shader_parameter/progress_f", 0.0, 10 * (Conductor.instance.step_delta / 1))
