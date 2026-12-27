extends Character

@onready var shadow: AnimatedSprite = $shadow

func _process(delta: float) -> void:
	shadow.animation = sprite.animation
	shadow.frame = sprite.frame
	shadow.offset = sprite.offset
	
	super(delta)
