extends Character

@onready var shadow: AnimateSymbol2D = $sub_viewport_container/sub_viewport/shadow

func _process(delta: float) -> void:
	shadow.symbol = sprite.symbol
	shadow.frame = sprite.frame
	shadow.offset = sprite.offset
	
	super(delta)
