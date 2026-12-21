extends Character

func get_direction() -> Vector2:
	return Input.get_vector("Move Left", "Move Right", "Move Up", "Move Down")
