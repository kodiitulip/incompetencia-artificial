extends Marker2D


func _unhandled_input(event: InputEvent) -> void:
	var e := event as InputEventMouseButton
	if e and e.button_index == MouseButton.MOUSE_BUTTON_LEFT:
		position = get_parent().get_local_mouse_position()
