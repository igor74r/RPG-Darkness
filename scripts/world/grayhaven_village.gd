extends Node2D
class_name GrayhavenVillage

const PLAYER_SCENE := preload("res://scenes/player/player.tscn")

var npc_data: Array[Dictionary] = [
	{"name": "Гарольд", "role": "Трактирщик", "dialogue": "Добро пожаловать в Серый Приют. Здесь путник может перевести дух.", "position": Vector2(470, 340)},
	{"name": "Бран", "role": "Кузнец", "dialogue": "Клинок должен быть продолжением руки. Загляни ко мне, когда понадобится снаряжение.", "position": Vector2(1130, 490)},
	{"name": "Элира", "role": "Целительница", "dialogue": "Не забывай беречь себя за стенами деревни. Лекарства не заменят осторожность.", "position": Vector2(660, 610)},
	{"name": "Эдрик", "role": "Староста", "dialogue": "Серый Приют невелик, но это дом для многих. Поговори с жителями, прежде чем отправляться в путь.", "position": Vector2(930, 640)}
]

var nearby_npc: Area2D
var dialogue_label: Label

func _ready() -> void:
	var player := PLAYER_SCENE.instantiate()
	player.position = Vector2(800, 720)
	add_child(player)
	_create_village_boundaries()
	_create_npcs()
	_create_hud()

func _create_village_boundaries() -> void:
	_add_wall(Vector2(800, 8), Vector2(1600, 16))
	_add_wall(Vector2(8, 500), Vector2(16, 1000))
	_add_wall(Vector2(1592, 500), Vector2(16, 1000))
	_add_wall(Vector2(800, 992), Vector2(1600, 16))
	_add_wall(Vector2(260, 185), Vector2(330, 30))
	_add_wall(Vector2(260, 370), Vector2(330, 24))
	_add_wall(Vector2(1310, 190), Vector2(320, 28))
	_add_wall(Vector2(1310, 375), Vector2(320, 24))

func _add_wall(at: Vector2, size: Vector2) -> void:
	var body := StaticBody2D.new()
	body.position = at
	body.collision_layer = 2
	body.collision_mask = 0
	var shape := CollisionShape2D.new()
	var rectangle := RectangleShape2D.new()
	rectangle.size = size
	shape.shape = rectangle
	body.add_child(shape)
	add_child(body)

func _create_npcs() -> void:
	for data in npc_data:
		var npc := Area2D.new()
		npc.name = String(data.name).to_snake_case()
		npc.position = data.position
		npc.collision_layer = 0
		npc.collision_mask = 1
		var shape := CollisionShape2D.new()
		var circle := CircleShape2D.new()
		circle.radius = 42.0
		shape.shape = circle
		npc.add_child(shape)
		var marker := Polygon2D.new()
		marker.polygon = PackedVector2Array([Vector2(0, -24), Vector2(-13, 0), Vector2(13, 0)])
		marker.color = Color("#d0b078")
		marker.position = Vector2(0, -42)
		npc.add_child(marker)
		var title := Label.new()
		title.text = "%s\\n%s" % [data.name, data.role]
		title.position = Vector2(-62, -78)
		title.add_theme_font_size_override("font_size", 15)
		title.add_theme_color_override("font_color", Color("#f0dfbd"))
		npc.add_child(title)
		npc.set_meta("dialogue", data.dialogue)
		npc.set_meta("display_name", data.name)
		npc.body_entered.connect(_on_player_near_npc.bind(npc))
		npc.body_exited.connect(_on_player_leave_npc.bind(npc))
		add_child(npc)

func _create_hud() -> void:
	var layer := CanvasLayer.new()
	add_child(layer)
	var panel := PanelContainer.new()
	panel.position = Vector2(24, 24)
	panel.add_theme_stylebox_override("panel", _panel_style())
	layer.add_child(panel)
	var text := Label.new()
	text.text = "СЕРЫЙ ПРИЮТ   •   БЕЗОПАСНАЯ ЗОНА\\nWASD / стрелки — движение     E — разговор"
	text.add_theme_font_size_override("font_size", 17)
	text.add_theme_color_override("font_color", Color("#ead9b9"))
	panel.add_child(text)
	dialogue_label = Label.new()
	dialogue_label.position = Vector2(260, 590)
	dialogue_label.size = Vector2(1080, 110)
	dialogue_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	dialogue_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	dialogue_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	dialogue_label.add_theme_font_size_override("font_size", 20)
	dialogue_label.add_theme_color_override("font_color", Color("#f4e5c7"))
	layer.add_child(dialogue_label)

func _panel_style() -> StyleBoxFlat:
	var style := StyleBoxFlat.new()
	style.bg_color = Color(0.08, 0.07, 0.06, 0.88)
	style.border_color = Color("#8c7654")
	style.set_border_width_all(2)
	style.set_corner_radius_all(7)
	style.content_margin_left = 14
	style.content_margin_right = 14
	style.content_margin_top = 10
	style.content_margin_bottom = 10
	return style

func _on_player_near_npc(body: Node2D, npc: Area2D) -> void:
	if body is PlayerMovement:
		nearby_npc = npc
		dialogue_label.text = "E — поговорить: %s, %s" % [npc.get_meta("display_name"), _npc_role(npc)]

func _on_player_leave_npc(body: Node2D, npc: Area2D) -> void:
	if body is PlayerMovement and nearby_npc == npc:
		nearby_npc = null
		dialogue_label.text = ""

func _npc_role(npc: Area2D) -> String:
	for data in npc_data:
		if data.name == npc.get_meta("display_name"):
			return data.role
	return "Житель"

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo and event.keycode == KEY_E:
		if is_instance_valid(nearby_npc):
			dialogue_label.text = "%s — %s\\n«%s»" % [nearby_npc.get_meta("display_name"), _npc_role(nearby_npc), nearby_npc.get_meta("dialogue")]
