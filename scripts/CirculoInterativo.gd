extends Node2D

@export var radius: float = 120.0
@export var palette: Array[Color] = [
	Color("3a86ff"), Color("ffbe0b"), Color("38b000"),
	Color("ff006e"), Color("8338ec"), Color("8d99ae")
]
var _color_idx: int = 0

func _ready() -> void:
	queue_redraw()
	_add_back_button()

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed:
		if event.keycode == KEY_ESCAPE:
			get_tree().change_scene_to_file("res://scenes/Menu.tscn")
		elif event.keycode == KEY_KP_ADD or (event.keycode == KEY_EQUAL and event.shift_pressed):
			radius *= 1.1; queue_redraw()
		elif event.keycode == KEY_KP_SUBTRACT or event.keycode == KEY_MINUS:
			radius = max(5.0, radius / 1.1); queue_redraw()
		elif event.keycode == KEY_C:
			_color_idx = (_color_idx + 1) % max(palette.size(), 1); queue_redraw()

func _draw() -> void:
	var size: Vector2 = get_viewport_rect().size
	# Fundo branco
	draw_rect(Rect2(Vector2.ZERO, size), Color(1,1,1))
	var center: Vector2 = size / 2.0
	var col: Color = palette[_color_idx] if palette.size() > 0 else Color.WHITE
	draw_circle(center, radius, col)
	draw_arc(center, radius, 0.0, TAU, 128, Color.BLACK, 2.0)

func _add_back_button() -> void:
	var layer := CanvasLayer.new()
	add_child(layer)
	var btn := Button.new()
	btn.text = "Voltar (Esc)"
	btn.position = Vector2(16, 16)
	btn.mouse_filter = Control.MOUSE_FILTER_PASS
	btn.pressed.connect(func(): get_tree().change_scene_to_file("res://scenes/Menu.tscn"))
	layer.add_child(btn)
