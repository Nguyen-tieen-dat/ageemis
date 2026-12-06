class_name UIStyle
extends Node2D

# Nen chung cho cac man hinh menu: ve nut bang _draw, xu ly cham bang
# InputEventScreenTouch (chuot duoc mo phong thanh cham theo project.godot).
const SCREEN := Rect2(0, 0, 1280, 720)
const BG := Color("1c3340")
const PANEL := Color("384d6d")
const PANEL_DARK := Color("2b3a52")
const ACCENT := Color("a6f5d9")
const TEXT := Color.WHITE
const SUB := Color("c8e1d8")
const WARN := Color("fff1a4")
const MUTED := Color("a5b7c4")

var ui_player: AudioStreamPlayer

func _ready() -> void:
 ui_player = AudioStreamPlayer.new()
 ui_player.bus = "UI"
 add_child(ui_player)
 queue_redraw()

func font() -> Font:
 return ThemeDB.fallback_font

func play_ui(sound_name := "select") -> void:
 var stream: AudioStream = load("res://audio/" + sound_name + ".wav")
 if stream != null and ui_player != null:
  ui_player.stream = stream
  ui_player.play()

func _buttons() -> Array:
 return []

func _press(_id: String) -> void:
 pass

func _input(event: InputEvent) -> void:
 if event is InputEventScreenTouch and event.pressed:
  var hit := hit_test(event.position)
  if hit != "":
   get_viewport().set_input_as_handled()
   _press(hit)

func hit_test(pos: Vector2) -> String:
 for button in _buttons():
  if button.get("enabled", true) and button.rect.has_point(pos):
   return String(button.id)
 return ""

func draw_button(rect: Rect2, label: String, enabled := true, font_size := 22) -> void:
 draw_rect(rect, PANEL if enabled else PANEL_DARK)
 draw_rect(rect, ACCENT if enabled else MUTED, false, 3.0)
 var color := TEXT if enabled else MUTED
 draw_string(font(), rect.position + Vector2(0, rect.size.y / 2.0 + font_size * 0.35), label, HORIZONTAL_ALIGNMENT_CENTER, rect.size.x, font_size, color)

func draw_buttons() -> void:
 for button in _buttons():
  draw_button(button.rect, String(button.label), button.get("enabled", true), int(button.get("font_size", 22)))

func draw_arrow_button(rect: Rect2, label: String) -> void:
 draw_rect(rect, PANEL)
 draw_rect(rect, ACCENT, false, 3.0)
 draw_string(font(), rect.position + Vector2(0, rect.size.y / 2.0 + 8), label, HORIZONTAL_ALIGNMENT_CENTER, rect.size.x, 22, TEXT)
