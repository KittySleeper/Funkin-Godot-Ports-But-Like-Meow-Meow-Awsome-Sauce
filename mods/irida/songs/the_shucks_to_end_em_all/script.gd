extends FunkinScript

# phase one stuff lolz
@onready var detg: Character
@onready var rose: Character
@onready var marvin: Character

var spectator_icon: CanvasItem

func _ready_post() -> void:
	for character: Character in [$detg_shadow, $detg_chair, $detg_run]:
		character.strumline = opponent.strumline
		
	for character: Character in [$marvin_shadow, $marvin_chair, $marvin_run]:
		character.strumline = player.strumline
		
	detg = game.opponent
	rose = game.spectator
	marvin = game.player
	
	game.stage.changePhase("dark")
	game.hud._change_hud_skin("dark")
	
	game.opponent = $detg_shadow	
	game.player = $marvin_shadow
	
	camera.zoom_lerps = false
	camera.position_lerps = false
	
	camera.position = game.player.camera_offset.global_position
	
	game.hud.health_bar.position.y += 5000
	game.hud.time_label.position.y -= 5000

	for strumline: Strumline2D in [game.hud.opponent_strumline, game.hud.player_strumline]:
		strumline.position.y -= 5000
	
	spectator_icon = HealthIcon.create_sprite(Game.instance.spectator.icon) if Game.instance.spectator else HealthIcon.create_sprite(HealthIcon.new())
	spectator_icon.position = Vector2(1000, -25)
	spectator_icon.flip_h = true
	spectator_icon.z_index = 1
	spectator_icon.modulate.a = 0.0
	game.hud.health_bar.icons.add_child(spectator_icon)

	game.hud.health_bar.reload_icons()
		
func _on_step_hit(step: int) -> void:
	match step:
		1:
			$videos/door.paused = false
		40:
			$videos/door.paused = true 
		170:
			$videos/door.queue_free()
			game.player.play_anim("intro", true, true)
			
		265:
			var epic_tween: Tween = create_tween().set_trans(Tween.TRANS_CIRC).set_ease(Tween.EASE_IN_OUT).set_parallel(true)
			epic_tween.tween_property(camera, "position", game.opponent.camera_offset.global_position, 16 * (Conductor.instance.step_delta / 1))
			epic_tween.tween_property(camera, "zoom", Vector2.ONE, 16 * (Conductor.instance.step_delta / 1))
			camera.zoom_target = Vector2.ONE
			
			for strumline: Strumline2D in [game.hud.opponent_strumline, game.hud.player_strumline]:
				create_tween().set_trans(Tween.TRANS_CIRC).set_ease(Tween.EASE_IN_OUT).tween_property(strumline, "position:y", strumline.position.y + 5000, 16 * (Conductor.instance.step_delta / 1))
			
		407:
			var epic_tween: Tween = create_tween().set_trans(Tween.TRANS_CIRC).set_ease(Tween.EASE_IN_OUT).set_parallel(true)
			epic_tween.tween_property(camera, "position", game.spectator.camera_offset.global_position, 16 * (Conductor.instance.step_delta / 1))
			epic_tween.tween_property(camera, "zoom", Vector2(0.75, 0.75), 16 * (Conductor.instance.step_delta / 1))
			camera.zoom_target = Vector2(0.75, 0.75)
			
			epic_tween.tween_property(game.hud.time_label, "position:y", game.hud.time_label.position.y + 5000, 16 * (Conductor.instance.step_delta / 1))
			epic_tween.tween_property(game.hud.health_bar, "position:y", game.hud.health_bar.position.y - 5000, 16 * (Conductor.instance.step_delta / 1))
			
		560:
			for character: Character in [game.opponent, game.player, game.spectator]:
				character.hide()

			game.opponent = detg
			
			game.player = marvin
			game.player.play_anim("intro", true, true)
			
			for character: Character in [game.opponent, game.player, game.spectator]:
				character.show()
				
			game.stage.changePhase("p1")
			game.hud._change_hud_skin("default")
			
			game.hud.health_bar.reload_icons()
			
			camera.zoom_lerps = true
			camera.position_lerps = true
		
			game.opponent.play_anim("intro", true, true)
			
		897:
			create_tween().tween_property($whateverthefuck/shucks, "modulate:a", 1, 8 * (Conductor.instance.step_delta / 1))
			
			await get_tree().create_timer(24 * (Conductor.instance.step_delta / 1), false).timeout
			create_tween().tween_property($whateverthefuck/shucks, "modulate:a", 0, 16 * (Conductor.instance.step_delta / 1))
		1409, 1921:
			var dark_tween: Tween = create_tween().set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_QUART).set_parallel(true)
			dark_tween.tween_property(game.stage.get_node("p1/colorcorrection/color_correction"), "material:shader_parameter/hue", -10, 16 * (Conductor.instance.step_delta / 1))
			dark_tween.tween_property(game.stage.get_node("p1/colorcorrection/color_correction"), "material:shader_parameter/brightness", -50, 16 * (Conductor.instance.step_delta / 1))
			dark_tween.tween_property(game.stage.get_node("p1/colorcorrection/color_correction"), "material:shader_parameter/saturation", 50, 16 * (Conductor.instance.step_delta / 1))
			dark_tween.tween_property(game.stage.get_node("p1/colorcorrection/color_correction"), "material:shader_parameter/contrast", 100, 16 * (Conductor.instance.step_delta / 1))
						
		1664, 2177, 4262:
			var dark_tween: Tween = create_tween().set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_QUART).set_parallel(true)
			dark_tween.tween_property(game.stage.get_node("p1/colorcorrection/color_correction"), "material:shader_parameter/hue", -10, 16 * (Conductor.instance.step_delta / 1))
			dark_tween.tween_property(game.stage.get_node("p1/colorcorrection/color_correction"), "material:shader_parameter/brightness", 0, 16 * (Conductor.instance.step_delta / 1))
			dark_tween.tween_property(game.stage.get_node("p1/colorcorrection/color_correction"), "material:shader_parameter/saturation", -10, 16 * (Conductor.instance.step_delta / 1))
			dark_tween.tween_property(game.stage.get_node("p1/colorcorrection/color_correction"), "material:shader_parameter/contrast", 30, 16 * (Conductor.instance.step_delta / 1))
		
		3231:
			var rose_icon_tween: Tween = create_tween().set_trans(Tween.TRANS_QUART).set_ease(Tween.EASE_OUT).set_parallel()
			rose_icon_tween.tween_property(spectator_icon, "modulate:a", 1.0, 1.0)
			rose_icon_tween.tween_property(spectator_icon, "position:x", 465, 0.5)

		3276:
			detg.play_anim("look", true, true)
			
		3489:
			detg.play_anim("look_back", true, true)
			
		3745:
			var rose_icon_tween: Tween = create_tween().set_trans(Tween.TRANS_CIRC).set_ease(Tween.EASE_IN_OUT).set_parallel()
			rose_icon_tween.tween_property(spectator_icon, "modulate:a", 0.0, 8 * (Conductor.instance.step_delta / 1))
			rose_icon_tween.tween_property(spectator_icon, "position:x", 1175, 8 * (Conductor.instance.step_delta / 1))
			rose_icon_tween.tween_property(spectator_icon, "rotation_degrees", 90, 8 * (Conductor.instance.step_delta / 1))
			
			var epic_tween:Tween = create_tween().set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_CIRC).set_parallel()
			
			for obj: Node in [game.hud.opponent_strumline, game.hud.player_strumline, game.hud.time_label]:
				epic_tween.tween_property(obj, "position:y", obj.position.y - 720, 16 * (Conductor.instance.step_delta / 1))
				epic_tween.tween_property(obj, "modulate:a", 1.0, 8 * (Conductor.instance.step_delta / 1))

			epic_tween.tween_property(game.hud.health_bar, "position:y", game.hud.health_bar.position.y + 720, 16 * (Conductor.instance.step_delta / 1))
			epic_tween.tween_property(game.hud.health_bar, "modulate:a", 0.0, 8 * (Conductor.instance.step_delta / 1))
			
			for char: Character in [detg, rose, marvin]:
				char.play_anim("shut", true, true)
				char.sprite.speed_scale = 0.82 # why is shut your trap too fast you fucking fuckers
				
		3999:
			var epic_tween:Tween = create_tween().set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_CIRC).set_parallel()
			
			for obj: Node in [game.hud.opponent_strumline, game.hud.player_strumline, game.hud.time_label]:
				epic_tween.tween_property(obj, "position:y", obj.position.y + 720, 16 * (Conductor.instance.step_delta / 1))
				epic_tween.tween_property(obj, "modulate:a", 1.0, 8 * (Conductor.instance.step_delta / 1))

			epic_tween.tween_property(game.hud.health_bar, "position:y", game.hud.health_bar.position.y - 720, 16 * (Conductor.instance.step_delta / 1))
			epic_tween.tween_property(game.hud.health_bar, "modulate:a", 1.0, 8 * (Conductor.instance.step_delta / 1))

			for char: Character in [detg, rose, marvin]:
				char.alt_animation = "_alt"
				char.sprite.speed_scale = 1
				
			rose.dances = false
			rose.alt_animation = ""
			rose.play_anim("idle_alt", true, true)
				
			var dark_tween: Tween = create_tween().set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_QUART).set_parallel(true)
			dark_tween.tween_property(game.stage.get_node("p1/colorcorrection/color_correction"), "material:shader_parameter/hue", -10, 16 * (Conductor.instance.step_delta / 1))
			dark_tween.tween_property(game.stage.get_node("p1/colorcorrection/color_correction"), "material:shader_parameter/brightness", -50, 16 * (Conductor.instance.step_delta / 1))
			dark_tween.tween_property(game.stage.get_node("p1/colorcorrection/color_correction"), "material:shader_parameter/saturation", 50, 16 * (Conductor.instance.step_delta / 1))
			dark_tween.tween_property(game.stage.get_node("p1/colorcorrection/color_correction"), "material:shader_parameter/contrast", 100, 16 * (Conductor.instance.step_delta / 1))
			
		4311:
			spectator.play_anim("dying", true, true)
			
		4320:
			$videos/lyrics.play()
		
		4345:
			var epic_tween:Tween = create_tween().set_trans(Tween.TRANS_CIRC).set_ease(Tween.EASE_IN_OUT).set_parallel()
			
			for obj: Node in [game.hud.opponent_strumline, game.hud.time_label]:
				epic_tween.tween_property(obj, "position:y", obj.position.y - 5000, 8 * (Conductor.instance.step_delta / 1))
				epic_tween.tween_property(obj, "modulate:a", 0.0, 16 * (Conductor.instance.step_delta / 1))
				
			epic_tween.tween_property(game.hud.health_bar, "modulate:a", 0.0, 16 * (Conductor.instance.step_delta / 1))
			epic_tween.tween_property(game.hud.health_bar, "position:y", game.hud.health_bar.position.y + 5000, 8 * (Conductor.instance.step_delta / 1))

			create_tween().tween_property($videos/lyrics, "modulate:a", 1, 8 * (Conductor.instance.step_delta / 1))
			
		4385:
			var epic_tween:Tween = create_tween().set_trans(Tween.TRANS_CIRC).set_ease(Tween.EASE_IN_OUT).set_parallel()
			epic_tween.tween_property(game.hud.player_strumline, "modulate:a", 0.0, 16 * (Conductor.instance.step_delta / 1))
			epic_tween.tween_property(game.hud.player_strumline, "position:x", game.hud.player_strumline.position.x + 1200, 12 * (Conductor.instance.step_delta / 1))

		4628:
			game.stage.changePhase("p2")
			
			game.opponent = $detg_chair
			game.player = $marvin_chair
			
			for character: Character in [game.opponent, game.player]:
				character.show()
				character.alt_animation = ""
		
			create_tween().tween_property(game.hud.player_strumline, "modulate:a", 1, 16 * (Conductor.instance.step_delta / 1))
			
			game.hud.player_strumline.position.x = 320.0
			game.hud.opponent_strumline.position = Vector2(-320, game.hud.opponent_strumline.position.y + 5000)
			game.hud.opponent_strumline.modulate.a = 0.25
			
			for obj: Node in [game.hud.health_bar, game.hud.time_label]:
				obj.modulate.a = 1.0
		
		4641:
			$videos/lyrics.queue_free()
			$whateverthefuck/red_when_needed.modulate.a = 1
			create_tween().tween_property($whateverthefuck/red_when_needed, "modulate:a", 0, 0.5)
			
			$whateverthefuck/AWSHUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUCKS.show()
			$whateverthefuck/AWSHUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUCKS.play("ShucksText ShucksText")
			
			camera.position_lerps = false
			
			camera.zoom = Vector2(0.52, 0.52)
			camera.camera_zoom = Vector2(0.52, 0.52)
			camera.zoom_target = Vector2(0.52, 0.52)
			
			camera.position = game.player.camera_offset.global_position + Vector2(0, -75)
			
		4731:
			var epic_tween: Tween = create_tween().set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_CIRC).set_parallel(true)

			epic_tween.tween_property(game.hud.opponent_strumline, "position:x", 320.0, 16 * Conductor.instance.step_delta)
			epic_tween.tween_property(game.hud.player_strumline, "position:x", 960.0, 16 * Conductor.instance.step_delta)

			epic_tween.tween_property(game.hud.health_bar, "position:y", game.hud.health_bar.position.y - 5000, 16 * Conductor.instance.step_delta)
			epic_tween.tween_property(game.hud.time_label, "position:y", game.hud.time_label.position.y + 5000, 16 * Conductor.instance.step_delta)
			
		4895, 4913, 4929, 4945, 4969, 4985, 5001, 5017:
			camera.zoom_target = Vector2(0.8, 0.8)
			create_tween().set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_EXPO).tween_property(camera, "zoom", Vector2(0.8, 0.8), 8 * (Conductor.instance.step_delta / 1))
			create_tween().set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_EXPO).tween_property(camera, "position", Vector2(750, 150), 8 * (Conductor.instance.step_delta / 1))
			
		4903, 4921, 4937, 4953, 4977, 4993, 5009:
			camera.zoom_target = Vector2(0.8, 0.8)
			create_tween().set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_EXPO).tween_property(camera, "zoom", Vector2(0.8, 0.8), 8 * (Conductor.instance.step_delta / 1))
			create_tween().set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_EXPO).tween_property(camera, "position", Vector2(150, -25), 8 * (Conductor.instance.step_delta / 1))
			
		5025:
			camera.zoom_target = Vector2(0.52, 0.52)
			create_tween().set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_EXPO).tween_property(camera, "zoom", Vector2(0.52, 0.52), 8 * (Conductor.instance.step_delta / 1))
			create_tween().set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_EXPO).tween_property(camera, "position", game.player.camera_offset.global_position + Vector2(0, -75), 8 * (Conductor.instance.step_delta / 1))
		
		5405:
			$videos/bitch.play()
			
			var epic_tween:Tween = create_tween().set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_CIRC).set_parallel()
			
			for strum: Strumline2D in [game.hud.opponent_strumline, game.hud.player_strumline]:
				epic_tween.tween_property(strum, "modulate:a", 0.0, 4 * (Conductor.instance.step_delta / 1))
			
			epic_tween.tween_property(game.hud.health_bar, "position:y", game.hud.health_bar.position.y + 720, 4 * (Conductor.instance.step_delta / 1))
			epic_tween.tween_property(game.hud.time_label, "position:y", game.hud.time_label .position.y - 720, 4 * (Conductor.instance.step_delta / 1))

		5423:
			var epic_tween:Tween = create_tween().set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_CIRC).set_parallel()
			
			for strum: Strumline2D in [game.hud.opponent_strumline, game.hud.player_strumline]:
				epic_tween.tween_property(strum, "modulate:a", 1.0, 4 * (Conductor.instance.step_delta / 1))
			
			epic_tween.tween_property(game.hud.health_bar, "position:y", game.hud.health_bar.position.y - 720, 4 * (Conductor.instance.step_delta / 1))
			epic_tween.tween_property(game.hud.time_label, "position:y", game.hud.time_label.position.y + 720, 4 * (Conductor.instance.step_delta / 1))

		5425:
			game.stage.changePhase("p3")
			$videos/bitch.queue_free()
			
			camera.zoom = Vector2(0.4, 0.4)
			camera.camera_zoom = Vector2(0.4, 0.4)
			camera.zoom_target = Vector2(0.4, 0.4)
			camera.position = Vector2(350, 200)
			
			game.opponent = $detg_run
			game.player = $marvin_run

			for character: Character in [game.opponent, game.player]:
				character.show()
				
			game.stage.get_node("p3/run").play("intro")
			
			game.stage.get_node("p3/run").animation_finished.connect(
				func () -> void:
					game.stage.get_node("p3/run").play("hallway")
			, CONNECT_ONE_SHOT)
			
			game.opponent.play_anim("intro", true, true)
			game.opponent.animation_finished.connect(
				func (_anim:StringName) -> void:
					game.opponent.dance(true)
			, CONNECT_ONE_SHOT)

			game.player.position += Vector2(500, 500)
			
			await get_tree().create_timer(0.67).timeout
			create_tween().tween_property(game.player, "position", Vector2(game.player.position.x - 500, game.player.position.y - 500), 4 * (Conductor.instance.step_delta / 1)).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_CIRC)
		
		5681:
			camera.zoom_target = Vector2(0.85, 0.85)
			create_tween().tween_property(camera, "zoom", Vector2(0.85, 0.85), 16 * (Conductor.instance.step_delta / 1)).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_IN_OUT)
			create_tween().tween_property(camera, "position", Vector2(100, 75), 16 * (Conductor.instance.step_delta / 1)).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_IN_OUT)

		5745:
			camera.zoom_target = Vector2(0.85, 0.85)
			create_tween().tween_property(camera, "zoom", Vector2(0.85, 0.85), 16 * (Conductor.instance.step_delta / 1)).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_IN_OUT)
			create_tween().tween_property(camera, "position", Vector2(850, 350), 16 * (Conductor.instance.step_delta / 1)).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_IN_OUT)
		
		5793:
			camera.position = Vector2(100, 75)
			
		5809:
			camera.zoom_target = Vector2(0.4, 0.4)
			create_tween().tween_property(camera, "zoom", Vector2(0.4, 0.4), 8 * (Conductor.instance.step_delta / 1)).set_trans(Tween.TRANS_EXPO).set_ease(Tween.EASE_OUT)
			create_tween().tween_property(camera, "position", Vector2(350, 200), 8 * (Conductor.instance.step_delta / 1)).set_trans(Tween.TRANS_EXPO).set_ease(Tween.EASE_OUT)
			
			stage.get_node("p3/run").play("bodies")
			
		6055:
			var epic_tween: Tween = create_tween().set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_CIRC).set_parallel()
			epic_tween.tween_property(game.player, "position", Vector2(game.player.position.x * 5, game.player.position.y * 5), 12 * (Conductor.instance.step_delta / 1))
			epic_tween.tween_property(game.player, "scale", Vector2(3.12, 3.12), 12 * (Conductor.instance.step_delta / 1))
		
		6065:
			create_tween().tween_property(game.hud, "modulate:a", 0.0, 24 * (Conductor.instance.step_delta / 1))
		
			game.opponent.play_anim("end", true, true)
			game.opponent.dances = false
			
			game.opponent.scale = Vector2(1.5, 1.5)
			game.opponent.position += Vector2(0, 1050)
			
			game.opponent.animation_finished.connect(
				func hes_dead(_anim_name: String) -> void:
					game.opponent.hide()
					
					$whateverthefuck/red_when_needed.color = Color.BLACK
					create_tween().tween_property($whateverthefuck/red_when_needed, "modulate:a", 1.0, 24 * (Conductor.instance.step_delta / 1))
			)
			
			stage.get_node("p3/run").play("end")
