extends Node2D

@export var units_per_100px: float = 2.0  # "zoom"
@export var a: float = 1.0
@export var b: float = -6.0
@export var c: float = 5.0

func _ready() -> void:
	queue_redraw()
	_add_back_button()

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and event.keycode == KEY_ESCAPE:
		get_tree().change_scene_to_file("res://scenes/Menu.tscn")

func _draw() -> void:
	var size: Vector2 = get_viewport_rect().size
	# Fundo branco (como no slide)
	draw_rect(Rect2(Vector2.ZERO, size), Color(1,1,1))
	var O: Vector2 = size / 2.0
	var S: float = 100.0 / max(units_per_100px, 0.001)

	# Eixos
	draw_line(Vector2(0, O.y), Vector2(size.x, O.y), Color(0.7, 0.7, 0.7), 1.0)
	draw_line(Vector2(O.x, 0), Vector2(O.x, size.y), Color(0.7, 0.7, 0.7), 1.0)

	# Curva y = ax² + bx + c
	var halfx: float = size.x / (2.0 * S)
	var steps: int = 600
	var pts: PackedVector2Array = PackedVector2Array()
	for i in range(steps + 1):
		var x: float = -halfx + (float(i) / float(steps)) * (2.0 * halfx)
		var y: float = a * x * x + b * x + c
		pts.append(Vector2(O.x + x * S, O.y - y * S))
	draw_polyline(pts, Color(1, 0.5, 0.0), 3.0)

	# Raízes e vértice
	var disc: float = b * b - 4.0 * a * c
	if a != 0.0 and disc >= 0.0:
		var r1: float = (-b - sqrt(disc)) / (2.0 * a)
		var r2: float = (-b + sqrt(disc)) / (2.0 * a)
		for r in [r1, r2]:
			var p: Vector2 = Vector2(O.x + r * S, O.y)
			_draw_cross(p, 7.0, Color.CRIMSON, 2.0)

	if a != 0.0:
		var xv: float = -b / (2.0 * a)
		var yv: float = a * xv * xv + b * xv + c
		var pv: Vector2 = Vector2(O.x + xv * S, O.y - yv * S)
		draw_circle(pv, 6.0, Color.DODGER_BLUE)

func _draw_cross(p: Vector2, s: float, col: Color, w: float = 2.0) -> void:
	draw_line(p + Vector2(-s, -s), p + Vector2(s, s), col, w)
	draw_line(p + Vector2(s, -s), p + Vector2(-s, s), col, w)

func _add_back_button() -> void:
	var layer := CanvasLayer.new()
	add_child(layer)
	var btn := Button.new()
	btn.text = "Voltar (Esc)"
	btn.position = Vector2(16, 16)
	btn.mouse_filter = Control.MOUSE_FILTER_PASS
	btn.pressed.connect(func(): get_tree().change_scene_to_file("res://scenes/Menu.tscn"))
	layer.add_child(btn)
