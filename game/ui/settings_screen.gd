extends "res://ui/ui_style.gd"

const ROWS := [
 {"id": "sfx_volume", "label": "AM LUONG SFX", "type": "volume", "note": ""},
 {"id": "ui_volume", "label": "AM LUONG GIAO DIEN", "type": "volume", "note": ""},
 {"id": "music_volume", "label": "AM LUONG NHAC", "type": "volume", "note": "NHAC CHUA CO — LUU TRUOC CHO SAU"},
 {"id": "vibration", "label": "RUNG", "type": "toggle", "note": "TAT RUNG KHI KHONG MUON"},
 {"id": "target_fps", "label": "KHUNG HINH / GIAY", "type": "fps", "note": "CHON 30 HOAC 60 FPS"},
]

func _buttons() -> Array:
 var buttons: Array = []
 for i in range(ROWS.size()):
  var row: Dictionary = ROWS[i]
  var y := 170.0 + i * 82.0
  if row.type == "volume":
   buttons.append({"rect": Rect2(560, y, 56, 52), "id": "%s:down" % row.id, "label": "-"})
   buttons.append({"rect": Rect2(780, y, 56, 52), "id": "%s:up" % row.id, "label": "+"})
  else:
   buttons.append({"rect": Rect2(560, y, 276, 52), "id": "%s:toggle" % row.id, "label": _row_value(row)})
 buttons.append({"rect": Rect2(460, 600, 360, 70), "id": "back", "label": "QUAY LAI"})
 return buttons

func _row_value(row: Dictionary) -> String:
 match String(row.type):
  "volume":
   return "%d%%" % int(RunConfig.settings.get(row.id, 0))
  "toggle":
   return "BAT" if RunConfig.vibration_enabled() else "TAT"
  _:
   return "%d FPS" % int(RunConfig.settings.get("target_fps", 60))

func _draw() -> void:
 draw_rect(SCREEN, BG)
 draw_string(font(), Vector2(120, 90), "CAI DAT", HORIZONTAL_ALIGNMENT_LEFT, -1, 36, ACCENT)
 for i in range(ROWS.size()):
  var row: Dictionary = ROWS[i]
  var y := 170.0 + i * 82.0
  draw_string(font(), Vector2(120, y + 34), String(row.label), HORIZONTAL_ALIGNMENT_LEFT, -1, 22, TEXT)
  if String(row.note) != "":
   draw_string(font(), Vector2(120, y + 58), String(row.note), HORIZONTAL_ALIGNMENT_LEFT, -1, 14, MUTED)
  if row.type == "volume":
   draw_string(font(), Vector2(650, y + 34), _row_value(row), HORIZONTAL_ALIGNMENT_LEFT, -1, 22, WARN)
 draw_buttons()
 draw_string(font(), Vector2(40, 705), "CAI DAT TU LUU — AM LUONG NHAC DUOC LUU TRUOC KHI CO NHAC", HORIZONTAL_ALIGNMENT_LEFT, -1, 16, MUTED)

func _press(id: String) -> void:
 if id == "back":
  play_ui("select")
  RunConfig.save_settings()
  get_tree().change_scene_to_file("res://ui/main_menu.tscn")
  return
 var key := id.get_slice(":", 0)
 var action := id.get_slice(":", 1)
 match action:
  "up":
   RunConfig.settings[key] = clampi(int(RunConfig.settings.get(key, 0)) + 10, 0, 100)
  "down":
   RunConfig.settings[key] = clampi(int(RunConfig.settings.get(key, 0)) - 10, 0, 100)
  "toggle":
   if key == "vibration":
    RunConfig.settings["vibration"] = not RunConfig.vibration_enabled()
   else:
    RunConfig.settings["target_fps"] = 30 if int(RunConfig.settings.get("target_fps", 60)) == 60 else 60
 RunConfig.apply_settings()
 RunConfig.save_settings()
 play_ui("select")
 queue_redraw()
