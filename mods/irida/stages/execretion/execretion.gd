extends Stage

func _ready_post() -> void:
	for meow_meows: Node in [$normal/ppipe1/Pipe1, $normal/parallax_2d/Pipe3, $normal/nblock4/Block4, $normal/nblock2/Block2, $normal/nblock3/Block3, $normal/nblock1/Block1, $normal/ppipe2/Pipe2, $normal/sun/sun]:
		meow_meows.position.y += 1280
	
	
func changePhase(phase: String) -> void:
	for child: Node in get_children():
		if child.name.begins_with(phase):
			child.show()
		else:
			if child.name != "post_processing":
				child.hide()
	
	match phase:
		pass
