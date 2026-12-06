extends "res://ui/ui_style.gd"

const WEAPON_ROWS := 8
const ROW_RECTS := []

var picker_open := false
var picker_page := 0
var picker_selected := ""

func _ready() -> void:
 super._ready()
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
 var buttons: Array = [
  {"rect": Rect2(200, 388, 56, 56), "id": "mode_prev", "label": "<"},
  {"rect": Rect2(640, 388, 56, 56), "id": "mode_next", "label": ">"},
  {"rect": Rect2(200, 468, 56, 56), "id": "tier_prev", "label": "<"},
  {"rect": Rect2(640, 468, 56, 56), "id": "tier_next", "label": ">"},
  {"rect": Rect2(880, 208, 220, 56), "id": "weapon_pick", "label": "CHON"},
  {"rect": Rect2(330, 570, 340, 80), "id": "start", "label": "BAT DAU"},
  {"rect": Rect2(700, 570, 220, 80), "id": "back", "label": "QUAY LAI"},
 ]
 return buttons

func _picker_buttons() -> Array:
 var buttons: Array = [
  {"rect": Rect2(300, 620, 120, 56), "id": "page_prev", "label": "<"},
  {"rect": Rect2(440, 620, 220, 56), "id": "picker_close", "label": "DONG"},
  {"rect": Rect2(680, 620, 120, 56), "id": "page_next", "label": ">"},
 ]
 for i in range(WEAPON_ROWS):
  var index := picker_page * WEAPON_ROWS + i
  if index < _weapon_count():
   buttons.append({"rect": Rect2(140, 108 + i * 62, 1000, 54), "id": "weapon:%d" % index})
 return buttons

func _draw() -> void:
 draw_rect(SCREEN, BG)
 draw_string(font(), Vector2(120, 80), "CHUAN BI TRAN", HORIZONTAL_ALIGNMENT_LEFT, -1, 36, ACCENT)
 draw_string(font(), Vector2(120, 148), "NHAN VAT: KIEM SI KHOI DAU (MAC DINH)", HORIZONTAL_ALIGNMENT_LEFT, -1, 22, TEXT)
 draw_string(font(), Vector2(560, 148), "NHAN VAT/SKIN KHAC: CHUA MO — CHO THIET KE", HORIZONTAL_ALIGNMENT_LEFT, -1, 17, MUTED)
 var weapon := RunConfig.current_weapon()
 draw_string(font(), Vector2(120, 236), "VU KHI: %s | %s" % [String(weapon.get("name", "?")).to_upper(), weapon.get("rarity_display", "?")], HORIZONTAL_ALIGNMENT_LEFT, -1, 22, TEXT)
 draw_string(font(), Vector2(120, 272), "SAT %.1f | TOC %.2f HIT/GIAY | TAM %d | DAY %d | BEN %d" % [
  float(weapon.get("damage", 0.0)),
  float(weapon.get("attacks_per_second", 0.0)),
  int(weapon.get("range_px", 0)),
  int(weapon.get("knockback_px", 0)),
  int(weapon.get("durability_max", 0)),
 ], HORIZONTAL_ALIGNMENT_LEFT, -1, 17, SUB)
 draw_string(font(), Vector2(120, 300), _passive_line(weapon), HORIZONTAL_ALIGNMENT_LEFT, -1, 17, SUB)
 draw_string(font(), Vector2(120, 328), _active_line(weapon), HORIZONTAL_ALIGNMENT_LEFT, -1, 17, SUB)
 draw_string(font(), Vector2(120, 380), "MAP: THANH PHO DO NAT", HORIZONTAL_ALIGNMENT_LEFT, -1, 22, TEXT)
 draw_string(font(), Vector2(560, 380), "MAP KHAC: CHUA MO — CHO THIET KE", HORIZONTAL_ALIGNMENT_LEFT, -1, 17, MUTED)
 draw_string(font(), Vector2(120, 424), "CHE DO: %s" % GameRules.MODE_TITLES[RunConfig.mode_id], HORIZONTAL_ALIGNMENT_LEFT, -1, 22, TEXT)
 draw_string(font(), Vector2(280, 460), GameRules.MODE_DESCRIPTIONS[RunConfig.mode_id], HORIZONTAL_ALIGNMENT_LEFT, -1, 17, MUTED)
 draw_string(font(), Vector2(120, 504), "MUC TIEU (MOC THU): %s" % _tier_label(), HORIZONTAL_ALIGNMENT_LEFT, -1, 22, TEXT)
 draw_string(font(), Vector2(280, 540), "MOC TIEU LA DE XUAT THU, LUAT BAO VE CHUA CHOT", HORIZONTAL_ALIGNMENT_LEFT, -1, 17, WARN)
 draw_buttons()
 draw_string(font(), Vector2(40, 705), "ENTER: BAT DAU | ESC: QUAY LAI", HORIZONTAL_ALIGNMENT_LEFT, -1, 16, MUTED)
 if picker_open:
  _draw_picker()

func _passive_line(weapon: Dictionary) -> String:
 var passive := String(weapon.get("passive_id", ""))
 if passive == "P01":
  return "BI DONG P01: MOI HIT THU 4 +30% SAT THUONG"
 return "BI DONG %s: CHUA THIET KE HIEU UNG" % passive

func _active_line(weapon: Dictionary) -> String:
 return "CHU DONG %s: CHUA THIET KE HIEU UNG (SKILL RIENG CHO TUNG VU KHI)" % String(weapon.get("active_id", ""))

func _tier_label() -> String:
 var goal := RunConfig.goal_value()
 if GameRules.is_kill_goal(RunConfig.mode_id):
  return "%d QUAI" % int(goal)
 return GameRules.clock_text(goal)

func _draw_picker() -> void:
 draw_rect(SCREEN, Color(0.02, 0.04, 0.1, 0.92))
 draw_string(font(), Vector2(140, 78), "CHON VU KHI — TRANG %d/%d" % [picker_page + 1, _page_count()], HORIZONTAL_ALIGNMENT_LEFT, -1, 28, ACCENT)
 var list := RunConfig.weapon_list()
 for i in range(WEAPON_ROWS):
  var index := picker_page * WEAPON_ROWS + i
  if index >= list.size():
   break
  var weapon: Dictionary = list[index]
  var rect := Rect2(140, 108 + i * 62, 1000, 54)
  var chosen: bool = String(weapon.get("id", "")) == picker_selected
  draw_rect(rect, PANEL if chosen else PANEL_DARK)
  draw_rect(rect, ACCENT if chosen else MUTED, false, 3.0 if chosen else 2.0)
  draw_string(font(), rect.position + Vector2(16, 34), "%s | %s | %s | SAT %.1f | TOC %.2f | TAM %d" % [
   weapon.get("id", "?"),
   weapon.get("name", "?"),
   weapon.get("rarity_display", "?"),
   float(weapon.get("damage", 0.0)),
   float(weapon.get("attacks_per_second", 0.0)),
   int(weapon.get("range_px", 0)),
  ], HORIZONTAL_ALIGNMENT_LEFT, -1, 18, TEXT)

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
 super._input(event)
 if event is InputEventKey and event.pressed and not event.echo:
  if event.keycode == KEY_ESCAPE:
   if picker_open:
    picker_open = false
    queue_redraw()
   else:
    _press("back")
  elif event.keycode == KEY_ENTER and not picker_open:
   _press("start")
