extends "res://ui/ui_style.gd"

const ROWS := [
 {"id": "sfx_volume", "label": "Âm lượng SFX", "type": "volume", "note": "Hiệu ứng chiến đấu"},
 {"id": "ui_volume", "label": "Âm lượng giao diện", "type": "volume", "note": "Tiếng bấm nút"},
 {"id": "music_volume", "label": "Âm lượng nhạc", "type": "volume", "note": "Nhạc chưa có — lưu trước cho sau"},
 {"id": "vibration", "label": "Rung", "type": "toggle", "note": "Tắt rung khi không muốn"},
 {"id": "target_fps", "label": "Khung hình / giây", "type": "fps", "note": "Chọn 30 hoặc 60 FPS"},
]

func _buttons() -> Array:
 var buttons: Array = []
 for i in range(ROWS.size()):
  var row: Dictionary = ROWS[i]
  var y := 158.0 + i * 88.0
  if row.type == "volume":
   buttons.append({"rect": Rect2(760, y, 58, 54), "id": "%s:down" % row.id, "label": "−", "font_size": 28})
   buttons.append({"rect": Rect2(986, y, 58, 54), "id": "%s:up" % row.id, "label": "+", "font_size": 28})
  else:
   buttons.append({"rect": Rect2(760, y, 284, 54), "id": "%s:toggle" % row.id, "label": _row_value(row)})
 buttons.append({"rect": Rect2(460, 620, 360, 72), "id": "back", "label": "QUAY LẠI", "primary": true})
 return buttons

func _row_value(row: Dictionary) -> String:
 match String(row.type):
  "volume":
   return "%d%%" % int(RunConfig.settings.get(row.id, 0))
  "toggle":
   return "BẬT" if RunConfig.vibration_enabled() else "TẮT"
  _:
   return "%d FPS" % int(RunConfig.settings.get("target_fps", 60))

func _draw() -> void:
 draw_screen_bg()
 draw_text(Vector2(120, 96), "CÀI ĐẶT", 40, ACCENT)
 for i in range(ROWS.size()):
  var row: Dictionary = ROWS[i]
  var y := 158.0 + i * 88.0
  draw_panel(Rect2(120, y, 700, 62), PANEL, BORDER, 14.0)
  draw_text(Vector2(148, y + 30), String(row.label), 21, TEXT)
  draw_text(Vector2(148, y + 52), String(row.note), 14, SUB)
  if row.type == "volume":
   draw_panel(Rect2(836, y, 132, 54), PANEL_LIGHT, BORDER, 12.0)
   draw_text(Vector2(836, y + 36), _row_value(row), 22, ACCENT, HORIZONTAL_ALIGNMENT_CENTER, 132.0)
 draw_buttons()
 draw_text(Vector2(640, 695), "Cài đặt tự lưu trên máy bạn", 15, SUB, HORIZONTAL_ALIGNMENT_CENTER, 900.0)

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

func _input(event: InputEvent) -> void:
 super(event)
 if event is InputEventKey and event.pressed and not event.echo and event.keycode == KEY_ESCAPE:
  _press("back")
