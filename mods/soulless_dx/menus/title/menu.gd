extends Node2D

@onready var camera: Camera2D = $camera
@onready var flashyflashy: ColorRect = $flashyflashy

@onready var title_text: Label = $title_text

@onready var blackthing: ColorRect = $title_shi/blackthing
@onready var logo: Sprite2D = $title_shi/logo
@onready var guy: AnimateSymbol2D = $title_shi/blackthing/guy

var words:Array[String] = [
	"follow taeskull",
	"hi i amxenotd",
	"Be smart, do your part, and leave a heart!",
	"Super FUCKING Mario",
	"Leave a heart!",
	"porkndogs promo",
	"download the dlcs",
	"if every porkchop were perfect\nwe wouldn't have hot dogs",
	"zach is old",
	"shoutouts to two tailed insanity",
	"wokeless xd",
	"cys remix",
	"Rob in sdx",
	"follow jschlatt",
	"mathematical dx",
	"im jumbo josh brah",
	"chatgpt",
	"FUCKING",
	"DISCORD",
	"there is a - at the star",
	"t",
	"we gettin rich with this one",
	"THAT FUCKING BIRD THAT I HATE",
	"are 6yuu all reedy to rob",
	"claude opus 5.5",
	"work on stratogem",
	"cherrythecool"
]

var guy_list:Array[String] = [
	"bf",
	"sas"
]
var guy_name:String = ""

var hoppin_dih:bool = false
var transitioning:bool = false
var has_shown_tits:bool = false
static var has_titled:bool = false

func _ready() -> void:
	randomize()
	guy_name = guy_list.pick_random()
	
	guy.frame = 0
	guy.play(guy_name + "Left")
	
	var music_player: AudioStreamPlayer = MenuSounds.music
	
	if not music_player.playing:
		Conductor.reset()
		music_player.play()

	Conductor.target_audio = music_player
	Conductor.tempo = 132.0
	
	Conductor.beat_hit.connect(_on_beat_hit)
	Conductor.step_hit.connect(_on_step_hit)
	
	if !has_titled:
		has_titled = true
	else:
		show_shi()


func _process(delta: float) -> void:
	camera.zoom = camera.zoom.lerp(Vector2.ONE, delta * 3.0)
	logo.scale = logo.scale.lerp(Vector2.ONE, delta * 3.0)
	logo.rotation_degrees = lerpf(logo.rotation_degrees, 0, delta * 3.0)


var meow:bool = false

func _on_beat_hit(beat:int) -> void:
	match beat:
		0:
			title_text.text = "Soulles DX team"
		4:
			title_text.text = "Soulles DX team\nAn KityEepr"
		8:
			title_text.text = "presents"
		12:
			title_text.text = "uh"
		13:
			title_text.text = "soulles dx\nin guhdo"
		15:
			title_text.text = "yeah"
		17:
			title_text.text = "umm"
		20:
			title_text.text = "where is the title screen"
		24:
			title_text.text = "on the drop?"
		26:
			title_text.text = "where's the drop"
		29:
			title_text.text = "what"
		30:
			title_text.text = "oh"
		31:
			title_text.text = words.pick_random()
		32:
			show_shi()
		64:
			hoppin_dih = true
			flash_of_doom()
	
	meow = !meow
	
	guy.frame = 0
	guy.play(guy_name + ("Left" if meow else "Right"))
	
	logo.scale = Vector2.ONE * 1.05
	
	if hoppin_dih:
		logo.rotation_degrees = -3.0 if meow else 3.0
		camera.zoom += Vector2.ONE * 0.03
		
		
func _on_step_hit(step:int) -> void:
	match step:
		61, 62, 63:
			title_text.text = words.pick_random()
			
			
func _unhandled_input(event: InputEvent) -> void:
	if transitioning or event.is_echo() or not event.is_pressed():
		return
		
	if event.is_action(&"menu_cancel") and not Global.is_mobile:
		get_tree().quit()
		
	if event.is_action(&"menu_accept"):
		if !has_shown_tits:
			show_shi()
		else:
			transitioning = true
			MenuSounds.confirm.play()
			SceneManager.transition_to_file("uid://bganfkwva6d8k")


func show_shi() -> void:
	if has_shown_tits: return
	
	has_shown_tits = true
	
	$vineboom.play()
	$title_shi.show()
	title_text.hide()
	
	flash_of_doom(1.0)
	
	var big_ol_guy: Tween = create_tween().set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_QUINT).set_parallel(true)
	big_ol_guy.tween_property(logo, "position:x", 930.0, 4.0)
	big_ol_guy.tween_property(blackthing, "position:x", -105.0, 4.0)

var flash_tween: Tween

func flash_of_doom(alpha: float = 0.5) -> void:
	flashyflashy.color.a = alpha
	
	if flash_tween != null:
		flash_tween.kill()
		
	flash_tween = create_tween()
	flash_tween.tween_property(flashyflashy, "color:a", 0.0, 2.0)
