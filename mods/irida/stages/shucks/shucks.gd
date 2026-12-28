extends Stage

@export var light:Node2D

var curPhase: String = ""
var rose_looking_dir:String = "left"
	
func _on_event_hit(event: EventData) -> void:
	if not game.spectator.singing and game.spectator.dances:
		if event.name.to_lower() == "camera pan":
			if event.data.side == &"player":
				rose_looking_dir = "right"
			elif event.data.side == &"opponent":
				rose_looking_dir = "left"
				
			spectator.dance_steps = ["idle_" + rose_looking_dir]
			spectator.play_anim("look_" + rose_looking_dir, true, true)
			
func _process(delta: float) -> void:	
	if light and light.get_parent().visible:
		light.rotation_degrees = sin(Conductor.instance.beat / 2) * 7.5;
		
	if $p3.visible:
		game.hud.rotation_degrees = sin(Conductor.instance.beat / 2) * 2;
		game.hud.position.x = sin(Conductor.instance.beat / 4) * 15;
		
	#$p1/colorcorrection/color_correction.material.set_shader_parameter("hue", $p1/colorcorrection/color_correction.material.get_shader_parameter("hue") + (0.85 * (delta * 60)))
	
func changePhase(phase: String) -> void:
	var bullshit:Array = ["p1", "p2", "p3"]
	
	for bull: String in bullshit:
		if bull.contains(phase):
			get_node(bull).show()
			print("meow")
		else:
			get_node(bull).hide()
			
	match phase:
		"dark":
			camera.snap_to_zoom(Vector2(1.25, 1.25))
			
			get_node("p1/postprocessing").hide()
			get_node("p1/colorcorrection").hide()

			game.opponent.hide()
			game.spectator.hide()
			game.player.hide()
			
		"p1":
			camera.snap_to_zoom(Vector2(0.4, 0.4))
			get_node("p1/postprocessing").show()
			get_node("p1/colorcorrection").show()
			
		"p2":
			game.opponent.hide()
			game.spectator.hide()
			game.player.hide()
			
		"p3":
			get_node("p1/postprocessing").hide()
			get_node("p1/colorcorrection").hide()
			
			game.opponent.hide()
			game.spectator.hide()
			game.player.hide()
