extends Node2D

@export_dir var songs_folder: String = "res://mods/soulless_dx/songs":
	set(v):
		songs_folder = v

		if songs_folder.ends_with("/"):
			songs_folder = songs_folder.left(-1)
			
@export var songs:Array[String] = []
@export var song_fallback_cover:Texture2D = preload("res://mods/soulless_dx/menus/song_sel/assets/portraits/him (9).jpg")

@onready var lil_song_portrait: Sprite2D = $rightThing/portrait
@onready var lil_song_label: Label = $rightThing/Label
@onready var song_obj_thing: Node2D = $songs

var transitioning:bool = false
static var song_selected:int = 0

func _ready() -> void:
	var music_player: AudioStreamPlayer = MenuSounds.music
	
	if not music_player.playing:
		Conductor.reset()
		music_player.play()

	Conductor.target_audio = music_player
	Conductor.tempo = 132.0
	
	var song_index:int = 0
	
	for song in songs:
		var obj: Label = Label.new()
		obj.position.y = song_index * 75
		obj.size = Vector2(1280 / 2, 720)
		obj.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		obj.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
		obj.name = get_song_meta(song).display_name
		obj.text = obj.name
		obj.label_settings = load("uid://cb5ywdrgsl4ep")
		song_obj_thing.add_child(obj)
		
		song_index += 1

	change_song()

func _process(delta: float) -> void:
	var obj_index:int = 0
	
	for obj: Label in song_obj_thing.get_children():
		obj.modulate.a = lerpf(obj.modulate.a, 1.0 if song_selected == obj_index else 0.15, FunkinUtils.lerp_weight(delta, 12))
		obj_index += 1
	
	song_obj_thing.position = song_obj_thing.position.lerp(Vector2(0, (song_selected * -1) * 75), FunkinUtils.lerp_weight(delta, 12))

func _unhandled_input(event: InputEvent) -> void:
	if transitioning or event.is_echo() or not event.is_pressed():
		return
		
	if event.is_action(&"menu_cancel") and not Global.is_mobile:
		SceneManager.transition_to_file("uid://bm1yxgcphoh7y")
		
	if event.is_action("ui_up") or event.is_action("ui_down"):
		change_song(roundi(Input.get_axis("ui_up", "ui_down")))
		
	if event.is_action(&"menu_accept"):
		transitioning = true
		MenuSounds.confirm.play()
		
		Game.load_settings[&"songs_folder"] = songs_folder
		Game.load_settings[&"song_name"] = songs[song_selected]
		Game.load_settings[&"song_difficulty"] = "hard"
		Game.load_settings[&"mode_name"] = "Freeplay"
		Game.load_settings[&"exit_scene_path"] = get_tree().current_scene.scene_file_path
		Game.load_settings[&"playlist"].clear()
		SceneManager.transition_to_file(SongLoader.get_scene_path(songs[song_selected], songs_folder))

func change_song(change:int = 0) -> void:
	MenuSounds.scroll.play()
	song_selected = wrapi(song_selected + change, 0, songs.size())
	
	var song_meta: SongMetadata = get_song_meta(songs[song_selected])
	lil_song_label.text = "%s\nBy: %s\nScore: %s" % [song_meta.display_name, song_meta.whatever_the_fuck.get("composer", "Your Mother!"), 0]
	lil_song_portrait.texture = song_meta.whatever_the_fuck.get("portrait", song_fallback_cover)

func get_song_meta(song: String) -> SongMetadata:
	if not ResourceLoader.exists("%s/%s/meta.tres" % [songs_folder, song]):
		return SongMetadata.new()

	var meta: SongMetadata = load("%s/%s/meta.tres" % [songs_folder, song])
	
	if not is_instance_valid(meta):
		return SongMetadata.new()

	return meta
