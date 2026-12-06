extends "res://ui/ui_style.gd"

func _buttons() -> Array:
 return [
  {"rect": Rect2(435, 385, 410, 82), "id": "play", "label": "CHOI"},
  {"rect": Rect2(435, 487, 410, 82), "id": "settings", "label": "CAI DAT"},
  {"rect": Rect2(435, 589, 410, 62), "id": "quit", "label": "THOAT"},
 ]

func _draw() -> void:
 draw_rect(SCREEN, BG)
 draw_string(font(), Vector2(370, 235), "AGEEMIS", HORIZONTAL_ALIGNMENT_LEFT, -1, 64, ACCENT)
 draw_string(font(), Vector2(372, 285), "ROGUELIKE SINH TON — BAN THU GIAI DOAN 1", HORIZONTAL_ALIGNMENT_LEFT, -1, 20, MUTED)
 draw_buttons()
 draw_string(font(), Vector2(40, 705), "BAM CHON HOAC DUNG PHIM — ENTER: CHOI, ESC: THOAT", HORIZONTAL_ALIGNMENT_LEFT, -1, 16, MUTED)

func _press(id: String) -> void:
 play_ui("select")
 match id:
  "play":
   get_tree().change_scene_to_file("res://ui/select_screen.tscn")
  "settings":
   get_tree().change_scene_to_file("res://ui/settings_screen.tscn")
  "quit":
   get_tree().quit()

func _input(event: InputEvent) -> void:
 super._input(event)
 if event is InputEventKey and event.pressed and not event.echo:
  if event.keycode in [KEY_ENTER, KEY_SPACE]:
   _press("play")
  elif event.keycode == KEY_ESCAPE:
   _press("quit")
