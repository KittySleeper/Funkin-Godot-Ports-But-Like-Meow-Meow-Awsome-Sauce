extends Stage

@onready var train: Sprite2D = $Train

var fart: bool = true
var trainOfs: float = 3.0
var trainRot: float = 0.05

func brrr() -> void:
	fart = not fart

	var dir := -1.0 if fart else 1.0

	train.position.y += trainOfs * dir
	opponent.position.y += trainOfs * dir
	player.position.y += trainOfs * dir

	train.rotation_degrees += trainRot * dir
	opponent.rotation_degrees += trainRot * dir
	player.rotation_degrees += trainRot * dir


func _ready_post() -> void:
	var timer := Timer.new()
	timer.wait_time = 0.08
	timer.one_shot = false
	timer.timeout.connect(brrr)
	add_child(timer)
	timer.start()
