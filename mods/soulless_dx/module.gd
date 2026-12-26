extends Node


func _ready() -> void:	
	MenuSounds.music.stream = load("uid://c6l41odlwbuku")
	#MenuSounds.scroll.stream = load("uid://bmt2cyc46u6om")
	#MenuSounds.confirm.stream = load("uid://cw4cxfwsg33fg")
	#MenuSounds.cancel.stream = load("uid://ks4syot2ec3p")
#
	#TitleScreen.in_intro = true
	#MainMenu.freeplay_scene = "uid://3rua2gpac5p8"
	SceneManager.replace_transitions_with(load("uid://bnchs0k05t35j"))
	SceneManager.swap_to_file("uid://bm1yxgcphoh7y")
