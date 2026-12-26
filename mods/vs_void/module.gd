extends Node


func _ready() -> void:
	MenuSounds.music.stream = load("uid://dergcpn8f5cju")
	MenuSounds.scroll.stream = load("uid://bmt2cyc46u6om")
	MenuSounds.confirm.stream = load("uid://cw4cxfwsg33fg")
	MenuSounds.cancel.stream = load("uid://ks4syot2ec3p")

	TitleScreen.in_intro = true
	MainMenu.freeplay_scene = "uid://d2b78pu4vk5rj"
	SceneManager.replace_transitions_with(load("uid://6c6svnfsdils"))
	SceneManager.swap_to_file("uid://byc7shhsc3kbm")
