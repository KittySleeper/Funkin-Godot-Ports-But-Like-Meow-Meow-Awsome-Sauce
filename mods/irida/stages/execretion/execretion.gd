extends Stage

func changePhase(phase: String) -> void:	
	for child: Node2D in get_children():
		if child.name.contains(phase):
			child.show()
		else:
			child.hide()
			
	#match phase:
	#	"dark":
	#		camera.snap_to_zoom(Vector2(1.25, 1.25))
	#		
	#		get_node("p1/postprocessing").hide()
	#		get_node("p1/colorcorrection").hide()
#
	#		game.opponent.hide()
	#		game.spectator.hide()
	#		game.player.hide()
	#		
	#	"p1":
	#		camera.snap_to_zoom(Vector2(0.4, 0.4))
	#		get_node("p1/postprocessing").show()
	#		get_node("p1/colorcorrection").show()
	#		
	#	"p2":
	#		game.opponent.hide()
	#		game.spectator.hide()
	#		game.player.hide()
	#		
	#	"p3":
	#		get_node("p1/postprocessing").hide()
	#		get_node("p1/colorcorrection").hide()
	#		
	#		game.opponent.hide()
	#		game.spectator.hide()
	#		game.player.hide()
