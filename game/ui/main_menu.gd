extends "res://ui/ui_style.gd"

func _buttons() -> Array:
 return [
  {"rect": Rect2(440, 330, 400, 84), "id": "play", "label": "CHƠI", "primary": true, "font_size": 30},
  {"rect": Rect2(440, 436, 400, 76), "id": "settings", "label": "CÀI ĐẶT"},
  {"rect": Rect2(440, 534, 400, 76), "id": "quit", "label": "THOÁT"},
 ]

func _draw() -> void:
 draw_screen_bg()
 draw_text(Vector2(640, 185), "AGEEMIS", 76, ACCENT, HORIZONTAL_ALIGNMENT_CENTER, 900.0)
 draw_text(Vector2(640, 232), "Roguelike sinh tồn — Bản thử Giai đoạn 1", 22, SUB, HORIZONTAL_ALIGNMENT_CENTER, 900.0)
 fill_round(Rect2(520, 258, 240, 5), ACCENT_DARK, 3.0)
 draw_buttons()
 draw_text(Vector2(640, 668), "Chạm để chơi • Enter: chơi • Esc: thoát", 16, SUB, HORIZONTAL_ALIGNMENT_CENTER, 900.0)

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
 super(event)
 if event is InputEventKey and event.pressed and not event.echo:
  if event.keycode in [KEY_ENTER, KEY_SPACE]:
   _press("play")
  elif event.keycode == KEY_ESCAPE:
   _press("quit")
