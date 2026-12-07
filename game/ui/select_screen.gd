extends "res://ui/ui_style.gd"

const WEAPON_ROWS := 8

var picker_open := false
var picker_page := 0
var picker_selected := ""

func _ready() -> void:
 super()
 picker_selected = RunConfig.weapon_id

func _weapon_count() -> int:
 return RunConfig.weapon_list().size()

func _page_count() -> int:
 return maxi(1, ceili(float(_weapon_count()) / WEAPON_ROWS))

func _buttons() -> Array:
 if picker_open:
  return _picker_buttons()
 return _main_buttons()

func _main_buttons() -> Array:
 return [
  {"rect": Rect2(320, 388, 58, 56), "id": "mode_prev", "label": "<", "font_size": 26},
  {"rect": Rect2(902, 388, 58, 56), "id": "mode_next", "label": ">", "font_size": 26},
  {"rect": Rect2(320, 472, 58, 56), "id": "tier_prev", "label": "<", "font_size": 26},
  {"rect": Rect2(902, 472, 58, 56), "id": "tier_next", "label": ">", "font_size": 26},
  {"rect": Rect2(886, 206, 174, 52), "id": "weapon_pick", "label": "CHỌN"},
  {"rect": Rect2(360, 576, 320, 80), "id": "start", "label": "BẮT ĐẦU", "primary": true, "font_size": 28},
  {"rect": Rect2(710, 576, 210, 80), "id": "back", "label": "QUAY LẠI"},
 ]

func _picker_buttons() -> Array:
 var buttons: Array = [
  {"rect": Rect2(300, 618, 120, 58), "id": "page_prev", "label": "<", "font_size": 26},
  {"rect": Rect2(440, 618, 220, 58), "id": "picker_close", "label": "ĐÓNG"},
  {"rect": Rect2(680, 618, 120, 58), "id": "page_next", "label": ">", "font_size": 26},
 ]
 for i in range(WEAPON_ROWS):
  var index := picker_page * WEAPON_ROWS + i
  if index < _weapon_count():
   buttons.append({"rect": Rect2(140, 108 + i * 62, 1000, 54), "id": "weapon:%d" % index})
 return buttons

func _draw() -> void:
 draw_screen_bg()
 draw_text(Vector2(120, 84), "CHUẨN BỊ TRẬN", 40, ACCENT)
 draw_panel(Rect2(120, 128, 940, 62), PANEL, BORDER, 14.0)
 draw_text(Vector2(148, 166), "Nhân vật: Kiếm sĩ khởi đầu (mặc định)", 21, TEXT)
 draw_text(Vector2(700, 166), "Nhân vật / skin khác: chưa mở", 15, SUB)
 var weapon := RunConfig.current_weapon()
 draw_panel(Rect2(120, 202, 750, 62), PANEL, BORDER, 14.0)
 draw_text(Vector2(148, 240), "Vũ khí: %s | %s" % [String(weapon.get("name", "?")), weapon.get("rarity_display", "?")], 21, TEXT)
 draw_text(Vector2(120, 296), "Sát thương %.1f • Tốc độ %.2f hit/giây • Tầm %d • Đẩy lùi %d • Bền %d" % [
  float(weapon.get("damage", 0.0)), float(weapon.get("attacks_per_second", 0.0)),
  int(weapon.get("range_px", 0)), int(weapon.get("knockback_px", 0)), int(weapon.get("durability_max", 0)),
 ], 16, SUB)
 draw_text(Vector2(120, 322), _passive_line(weapon), 16, SUB)
 draw_text(Vector2(120, 348), _active_line(weapon), 16, SUB)
 draw_panel(Rect2(120, 384, 940, 62), PANEL, BORDER, 14.0)
 draw_text(Vector2(148, 422), "Bản đồ: Thành phố đổ nát", 21, TEXT)
 draw_text(Vector2(700, 422), "Bản đồ khác: chưa mở", 15, SUB)
 draw_panel(Rect2(120, 462, 940, 62), PANEL, BORDER, 14.0)
 draw_text(Vector2(148, 500), "Chế độ: %s" % GameRules.MODE_TITLES[RunConfig.mode_id], 21, TEXT)
 draw_text(Vector2(420, 500), GameRules.MODE_DESCRIPTIONS[RunConfig.mode_id], 15, SUB)
 draw_panel(Rect2(120, 536, 940, 30), Color(0, 0, 0, 0), Color(0, 0, 0, 0), 0.0, 0.0)
 draw_text(Vector2(390, 513), "Mục tiêu: %s" % _tier_label(), 19, ACCENT)
 draw_buttons()
 draw_text(Vector2(120, 690), "Mục tiêu đã duyệt 07/12/2026 • Bảo vệ: mục tiêu 1000 HP", 15, SUB)
 if picker_open:
  _draw_picker()

func _passive_line(weapon: Dictionary) -> String:
 var passive := String(weapon.get("passive_id", ""))
 if passive == "P01":
  return "Bị động P01: mỗi hit thứ 4 +30% sát thương"
 return "Bị động %s: chưa thiết kế hiệu ứng" % passive

func _active_line(weapon: Dictionary) -> String:
 return "Chủ động %s: chưa thiết kế hiệu ứng (kỹ năng riêng từng vũ khí)" % String(weapon.get("active_id", ""))

func _tier_label() -> String:
 var goal := RunConfig.goal_value()
 if GameRules.is_kill_goal(RunConfig.mode_id):
  return "%d quái" % int(goal)
 return GameRules.clock_text(goal)

func _draw_picker() -> void:
 draw_rect(SCREEN, Color(0.03, 0.05, 0.1, 0.92))
 draw_text(Vector2(140, 82), "CHỌN VŨ KHÍ — Trang %d/%d" % [picker_page + 1, _page_count()], 30, ACCENT)
 var list := RunConfig.weapon_list()
 for i in range(WEAPON_ROWS):
  var index := picker_page * WEAPON_ROWS + i
  if index >= list.size():
   break
  var weapon: Dictionary = list[index]
  var rect := Rect2(140, 108 + i * 62, 1000, 54)
  var chosen: bool = String(weapon.get("id", "")) == picker_selected
  draw_panel(rect, PANEL_LIGHT if chosen else PANEL, ACCENT if chosen else BORDER, 12.0, 3.0 if chosen else 2.0)
  draw_text(rect.position + Vector2(16, 36), "%s | %s | %s | Sát %.1f | Tốc %.2f | Tầm %d" % [
   weapon.get("id", "?"), weapon.get("name", "?"), weapon.get("rarity_display", "?"),
   float(weapon.get("damage", 0.0)), float(weapon.get("attacks_per_second", 0.0)), int(weapon.get("range_px", 0)),
  ], 18, TEXT)

func _press(id: String) -> void:
 if picker_open:
  if id.begins_with("weapon:"):
   var index := int(id.get_slice(":", 1))
   var list := RunConfig.weapon_list()
   if index >= 0 and index < list.size():
    RunConfig.select_weapon(String(list[index].get("id", "")))
    picker_selected = RunConfig.weapon_id
    picker_open = false
    play_ui("select")
    queue_redraw()
   return
  match id:
   "page_prev":
    picker_page = posmod(picker_page - 1, _page_count())
   "page_next":
    picker_page = posmod(picker_page + 1, _page_count())
   "picker_close":
    picker_open = false
  play_ui("select")
  queue_redraw()
  return
 match id:
  "mode_prev", "mode_next":
   var step := 1 if id == "mode_next" else -1
   var current := GameRules.MODES.find(RunConfig.mode_id)
   RunConfig.set_mode(GameRules.MODES[posmod(current + step, GameRules.MODES.size())])
  "tier_prev", "tier_next":
   var step := 1 if id == "tier_next" else -1
   RunConfig.set_mode_tier(RunConfig.mode_tier + step)
  "weapon_pick":
   picker_open = true
   picker_page = clampi(picker_page, 0, _page_count() - 1)
  "start":
   play_ui("select")
   get_tree().change_scene_to_file("res://main.tscn")
   return
  "back":
   play_ui("select")
   get_tree().change_scene_to_file("res://ui/main_menu.tscn")
   return
 play_ui("select")
 queue_redraw()

func _input(event: InputEvent) -> void:
 super(event)
 if event is InputEventKey and event.pressed and not event.echo:
  if event.keycode == KEY_ESCAPE:
   if picker_open:
    picker_open = false
    queue_redraw()
   else:
    _press("back")
  elif event.keycode == KEY_ENTER and not picker_open:
   _press("start")
