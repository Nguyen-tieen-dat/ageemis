class_name UIStyle
extends Node2D

# Nen chung cho cac man hinh menu/HUD: panel bo tron, gradient, chu bong,
# xu ly cham (chuot duoc mo phong thanh cham theo project.godot).
# Phong cach tham khao game sinh ton hien dai: nen dam, panel tron,
# nhan manh vang, chu ro net.
const SCREEN := Rect2(0, 0, 1280, 720)
const BG_TOP := Color("0b1220")
const BG_BOTTOM := Color("16233a")
const PANEL := Color("1b2a3e")
const PANEL_LIGHT := Color("24374f")
const BORDER := Color("355170")
const ACCENT := Color("ffd257")
const ACCENT_DARK := Color("c9931f")
const CYAN := Color("5fd4e8")
const TEXT := Color("f2f6fa")
const SUB := Color("9fb3c8")
const DANGER := Color("ff6b6b")
const GOOD := Color("6fe08a")

var ui_player: AudioStreamPlayer

func _ready() -> void:
 ui_player = AudioStreamPlayer.new()
 ui_player.bus = "UI"
 add_child(ui_player)
 RunConfig.play_music("menu")
 queue_redraw()

func font() -> Font:
 return ThemeDB.fallback_font

func play_ui(sound_name := "select") -> void:
 var stream: AudioStream = load("res://audio/" + sound_name + ".ogg")
 if stream != null and ui_player != null:
  ui_player.stream = stream
  ui_player.play()

# ---------- phep ve ----------

func draw_screen_bg() -> void:
 for i in range(12):
  var t := i / 11.0
  draw_rect(Rect2(0, SCREEN.size.y * i / 12.0, SCREEN.size.x, SCREEN.size.y / 12.0 + 1.0), BG_TOP.lerp(BG_BOTTOM, t))
 draw_rect(Rect2(0, 0, SCREEN.size.x, 22), Color(0, 0, 0, 0.30))
 draw_rect(Rect2(0, SCREEN.size.y - 22, SCREEN.size.x, 22), Color(0, 0, 0, 0.30))

func fill_round(rect: Rect2, color: Color, radius := 14.0) -> void:
 var r := minf(radius, minf(rect.size.x, rect.size.y) * 0.5)
 draw_circle(rect.position + Vector2(r, r), r, color)
 draw_circle(rect.position + Vector2(rect.size.x - r, r), r, color)
 draw_circle(rect.position + Vector2(r, rect.size.y - r), r, color)
 draw_circle(rect.position + Vector2(rect.size.x - r, rect.size.y - r), r, color)
 draw_rect(Rect2(rect.position + Vector2(r, 0), Vector2(rect.size.x - 2.0 * r, rect.size.y)), color)
 draw_rect(Rect2(rect.position + Vector2(0, r), Vector2(rect.size.x, rect.size.y - 2.0 * r)), color)

func draw_panel(rect: Rect2, fill: Color = PANEL, border: Color = BORDER, radius := 16.0, border_w := 2.0) -> void:
 if border_w > 0.0:
  fill_round(rect.grow(border_w), border, radius + border_w)
 fill_round(rect, fill, radius)

func draw_text(pos: Vector2, text: String, size := 20, color: Color = TEXT, align := HORIZONTAL_ALIGNMENT_LEFT, width := -1.0, shadow := true) -> void:
 if shadow:
  draw_string(font(), pos + Vector2(2, 2), text, align, width, size, Color(0, 0, 0, 0.55))
 draw_string(font(), pos, text, align, width, size, color)

func draw_button(rect: Rect2, label: String, primary := false, font_size := 24) -> void:
 var top := ACCENT if primary else PANEL_LIGHT
 var bottom := ACCENT_DARK if primary else PANEL
 var border := Color("ffe9a8") if primary else BORDER
 fill_round(rect.grow(3), border, 18.0)
 for i in range(6):
  var t := i / 5.0
  fill_round(Rect2(rect.position + Vector2(0, rect.size.y * i / 6.0), Vector2(rect.size.x, rect.size.y / 6.0 + 1.0)), top.lerp(bottom, t), 16.0)
 var color := Color("2a1c05") if primary else TEXT
 draw_text(rect.position + Vector2(0, rect.size.y / 2.0 + font_size * 0.35), label, font_size, color, HORIZONTAL_ALIGNMENT_CENTER, rect.size.x)

func draw_bar(rect: Rect2, ratio: float, fill: Color, back := Color("0e1826"), height_line := false) -> void:
 fill_round(rect.grow(2), Color("0a111c"), 10.0)
 fill_round(rect, back, 8.0)
 var w := rect.size.x * clampf(ratio, 0.0, 1.0)
 if w > 2.0:
  var fill_rect := Rect2(rect.position, Vector2(w, rect.size.y))
  fill_round(fill_rect.grow(0.0), fill, 8.0)
  if w < rect.size.x:
   draw_rect(Rect2(rect.position + Vector2(maxf(w - 6.0, 0.0), 0), Vector2(minf(6.0, w), rect.size.y)), fill)

# ---------- xu ly nut ----------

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

func draw_buttons() -> void:
 for button in _buttons():
  if button.get("visible", true):
   draw_button(button.rect, String(button.label), button.get("primary", false), int(button.get("font_size", 24)))

func draw_arrow_button(rect: Rect2, label: String) -> void:
 draw_panel(rect, PANEL_LIGHT, BORDER, 12.0)
 draw_text(rect.position + Vector2(0, rect.size.y / 2.0 + 8), label, 22, ACCENT, HORIZONTAL_ALIGNMENT_CENTER, rect.size.x)
