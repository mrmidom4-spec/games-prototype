extends Node2D

var pieces: Array[Rect2] = []
var dragging := -1
var offset := Vector2.ZERO
var label: Label

func _ready() -> void:
	for i in 8:
		pieces.append(Rect2(Vector2(100 + i * 130, 300), Vector2(60, 120)))
	var layer := CanvasLayer.new()
	add_child(layer)
	label = Label.new()
	label.position = Vector2(200, 120)
	label.add_theme_font_size_override("font_size", 32)
	layer.add_child(label)

func _process(delta: float) -> void:
	label.text = "FPS: %d | %.1f ms |\n%s\n%s" % [
		Engine.get_frames_per_second(),
		delta * 1000.0,
		RenderingServer.get_video_adapter_name(),
		str(DisplayServer.window_get_size())]
	queue_redraw()
func _draw() -> void:
	for r in pieces:
		draw_rect(r, Color.WHITE)
		draw_rect(r, Color.BLACK, false, 3.0)
		var mid := r.position.y + r.size.y / 2
		draw_line(Vector2(r.position.x, mid), Vector2(r.end.x, mid), Color.BLACK, 3.0)

func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed:
			for i in range(pieces.size() - 1, -1, -1):
				if pieces[i].has_point(event.position):
					dragging = i
					offset = pieces[i].position - event.position
					break
		else:
			dragging = -1
	elif event is InputEventMouseMotion and dragging != -1:
		var r: Rect2 = pieces[dragging]
		r.position = event.position + offset
		pieces[dragging] = r
