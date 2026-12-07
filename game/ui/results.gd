extends "res://ui/ui_style.gd"

func _result() -> Dictionary:
 return RunConfig.last_result

func _buttons() -> Array:
 return [
  {"rect": Rect2(330, 540, 300, 78), "id": "replay", "label": "CHƠI LẠI", "primary": true},
  {"rect": Rect2(660, 540, 300, 78), "id": "menu", "label": "VỀ MENU"},
 ]

func _draw() -> void:
 draw_screen_bg()
 var result := _result()
 var win: bool = result.get("win", false)
 draw_text(Vector2(640, 170), "THẮNG!" if win else "THUA!", 64, GOOD if win else DANGER, HORIZONTAL_ALIGNMENT_CENTER, 900.0)
 var mode_id := String(result.get("mode_id", "survival"))
 var tier := int(result.get("mode_tier", 0))
 var goal := GameRules.goal_value(mode_id, tier)
 var goal_label := "%d quái" % int(goal) if GameRules.is_kill_goal(mode_id) else GameRules.clock_text(goal)
 draw_text(Vector2(640, 218), "Chế độ: %s — Mục tiêu %s" % [GameRules.MODE_TITLES[mode_id], goal_label], 20, SUB, HORIZONTAL_ALIGNMENT_CENTER, 900.0)
 draw_panel(Rect2(390, 260, 500, 220), PANEL, BORDER, 18.0)
 var lines := [
  ["Thời gian", GameRules.clock_text(float(result.get("time_sec", 0.0)))],
  ["Quái đã hạ", str(int(result.get("kills", 0)))],
  ["Cấp đạt được", str(int(result.get("level", 0)))],
 ]
 for i in range(lines.size()):
  var y := 306.0 + i * 62.0
  draw_text(Vector2(430, y), String(lines[i][0]), 21, SUB)
  draw_text(Vector2(850, y), String(lines[i][1]), 21, ACCENT, HORIZONTAL_ALIGNMENT_RIGHT, 0.0)
  if i < lines.size() - 1:
   draw_rect(Rect2(430, y + 20, 420, 1), Color(1, 1, 1, 0.08))
 draw_text(Vector2(640, 512), "Phần thưởng và khám phá sẽ có sau — chưa thiết kế", 16, SUB, HORIZONTAL_ALIGNMENT_CENTER, 900.0)
 draw_buttons()
 draw_text(Vector2(640, 668), "R: chơi lại • Esc: về menu", 16, SUB, HORIZONTAL_ALIGNMENT_CENTER, 900.0)

func _press(id: String) -> void:
 play_ui("select")
 match id:
  "replay":
   get_tree().change_scene_to_file("res://main.tscn")
  "menu":
   get_tree().change_scene_to_file("res://ui/main_menu.tscn")

func _input(event: InputEvent) -> void:
 super(event)
 if event is InputEventKey and event.pressed and not event.echo:
  if event.keycode == KEY_R:
   _press("replay")
  elif event.keycode == KEY_ESCAPE:
   _press("menu")
