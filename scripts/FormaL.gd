extends Node3D

@export var cube_size: float = 1.0
@export var color: Color = Color(0.8, 0.8, 0.8)

@export var step_deg_per_sec: float = 90.0
var rot_x: float = 0.0
var rot_y: float = 0.0

func _ready() -> void:
	_build_L()
	_add_camera_and_light()
	_add_back_button()

func _process(delta: float) -> void:
	var step: float = deg_to_rad(step_deg_per_sec) * delta
	if Input.is_action_pressed("ui_right"):
		rot_y += step
	if Input.is_action_pressed("ui_left"):
		rot_y -= step
	if Input.is_action_pressed("ui_up"):
		rot_x += step
	if Input.is_action_pressed("ui_down"):
		rot_x -= step
	rotation = Vector3(rot_x, rot_y, 0.0)

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and event.keycode == KEY_ESCAPE:
		get_tree().change_scene_to_file("res://scenes/Menu.tscn")

func _build_L() -> void:
	# L com ~5 cubos (3 na perna + 2 no pé)
	var positions: Array[Vector3] = [
		Vector3(0, 0, 0),
		Vector3(1, 0, 0),
		Vector3(2, 0, 0),
		Vector3(0, 1, 0),
		Vector3(0, 2, 0),
	]
	for p in positions:
		var box := BoxMesh.new()
		box.size = Vector3.ONE * cube_size
		var mi := MeshInstance3D.new()
		mi.mesh = box
		mi.position = p * cube_size
		var mat := StandardMaterial3D.new()
		mat.albedo_color = color
		mi.material_override = mat
		add_child(mi)

func _add_camera_and_light() -> void:
	if not get_node_or_null("Camera3D"):
		var cam := Camera3D.new()
		cam.name = "Camera3D"
		add_child(cam)
		# Como no slide: pos (0,1,3) olhando para origem
		cam.look_at_from_position(Vector3(0, 1, 3), Vector3.ZERO, Vector3.UP)
	if not get_node_or_null("Sun"):
		var sun := DirectionalLight3D.new()
		sun.name = "Sun"
		sun.rotation_degrees = Vector3(-50, 30, 0)
		add_child(sun)

func _add_back_button() -> void:
	var layer := CanvasLayer.new()
	add_child(layer)
	var btn := Button.new()
	btn.text = "Voltar (Esc)"
	btn.position = Vector2(16, 16)
	btn.mouse_filter = Control.MOUSE_FILTER_PASS
	btn.pressed.connect(func(): get_tree().change_scene_to_file("res://scenes/Menu.tscn"))
	layer.add_child(btn)
	var info := Label.new()
	info.text = "setinhas do teclas para nevegar. ESC volta."
	info.position = Vector2(16, 48)
	info.add_theme_font_size_override("font_size", 14)
	layer.add_child(info)
