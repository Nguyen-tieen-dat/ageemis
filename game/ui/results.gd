extends "res://ui/ui_style.gd"

func _result() -> Dictionary:
 return RunConfig.last_result

func _buttons() -> Array:
 return [
  {"rect": Rect2(330, 520, 300, 76), "id": "replay", "label": "CHOI LAI"},
  {"rect": Rect2(660, 520, 300, 76), "id": "menu", "label": "VE MENU"},
 ]

func _draw() -> void:
 draw_rect(SCREEN, BG)
 var result := _result()
 var win: bool = result.get("win", false)
 draw_string(font(), Vector2(420, 180), "THANG!" if win else "THUA!", HORIZONTAL_ALIGNMENT_LEFT, -1, 56, ACCENT if win else Color("ff8b7d"))
 var mode_id := String(result.get("mode_id", "survival"))
 var tier := int(result.get("mode_tier", 0))
 var goal := GameRules.goal_value(mode_id, tier)
 var goal_label := "%d QUAI" % int(goal) if GameRules.is_kill_goal(mode_id) else GameRules.clock_text(goal)
 draw_string(font(), Vector2(380, 250), "CHE DO: %s — MUC TIEU %s (MOC THU)" % [GameRules.MODE_TITLES[mode_id], goal_label], HORIZONTAL_ALIGNMENT_LEFT, -1, 22, SUB)
 draw_string(font(), Vector2(380, 310), "THOI GIAN: %s" % GameRules.clock_text(float(result.get("time_sec", 0.0))), HORIZONTAL_ALIGNMENT_LEFT, -1, 24, TEXT)
 draw_string(font(), Vector2(380, 350), "QUAI DA HA: %d" % int(result.get("kills", 0)), HORIZONTAL_ALIGNMENT_LEFT, -1, 24, TEXT)
 draw_string(font(), Vector2(380, 390), "CAP DAT DUOC: %d" % int(result.get("level", 0)), HORIZONTAL_ALIGNMENT_LEFT, -1, 24, TEXT)
 draw_string(font(), Vector2(380, 450), "PHAN THUONG VA KHAM PHA SE CO SAU — CHUA THIET KE", HORIZONTAL_ALIGNMENT_LEFT, -1, 18, MUTED)
 draw_buttons()
 draw_string(font(), Vector2(40, 705), "R: CHOI LAI | ESC: VE MENU", HORIZONTAL_ALIGNMENT_LEFT, -1, 16, MUTED)

func _press(id: String) -> void:
 play_ui("select")
 match id:
  "replay":
   get_tree().change_scene_to_file("res://main.tscn")
  "menu":
   get_tree().change_scene_to_file("res://ui/main_menu.tscn")

func _input(event: InputEvent) -> void:
 super._input(event)
 if event is InputEventKey and event.pressed and not event.echo:
  if event.keycode == KEY_R:
   _press("replay")
  elif event.keycode == KEY_ESCAPE:
   _press("menu")
