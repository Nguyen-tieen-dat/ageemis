extends "res://ui/ui_style.gd"

# HUD + lop phu cua tran, nam trong CanvasLayer de luon ve tren the gioi,
# rig nhan vat va quai (khong con bi quai de len bang the/lua chon).
# Du lieu lay tu game (main.gd) qua bien `game`.

var game

func _process(_delta: float) -> void:
 queue_redraw()

func _buttons() -> Array:
 return []

func _draw() -> void:
 if game == null:
  return
 _draw_top_bar()
 _draw_weapon_chip()
 _draw_notice()
 _draw_action_buttons()
 _draw_hints()
 if game.level_pending:
  _draw_card_overlay()
 if game.finish_timer >= 0.0:
  _draw_finish_banner()

func _draw_top_bar() -> void:
 var hp_ratio: float = clampf(game.hp / maxf(1.0, game.max_hp), 0.0, 1.0)
 draw_panel(Rect2(24, 20, 360, 66), Color(0, 0, 0, 0.42), BORDER, 14.0)
 draw_bar(Rect2(38, 32, 250, 18), hp_ratio, DANGER.lerp(GOOD, hp_ratio))
 draw_text(Vector2(298, 48), "%d/%d" % [int(game.hp), int(game.max_hp)], 16, TEXT)
 var xp_ratio: float = clampf(float(game.xp) / float(CombatRules.xp_needed(game.level)), 0.0, 1.0)
 draw_bar(Rect2(38, 58, 250, 12), xp_ratio, CYAN)
 draw_panel(Rect2(300, 52, 70, 26), PANEL_LIGHT, ACCENT, 10.0)
 draw_text(Vector2(300, 71), "Cấp %d" % game.level, 15, ACCENT, HORIZONTAL_ALIGNMENT_CENTER, 70.0)
 var objective := GameRules.objective_text(game.mode_id, game.mode_tier)
 draw_panel(Rect2(470, 20, 340, 52), Color(0, 0, 0, 0.42), BORDER, 14.0)
 draw_text(Vector2(640, 44), objective, 17, ACCENT, HORIZONTAL_ALIGNMENT_CENTER, 340.0)
 draw_text(Vector2(640, 64), game._objective_progress(), 14, SUB, HORIZONTAL_ALIGNMENT_CENTER, 340.0)
 draw_panel(Rect2(1050, 20, 206, 52), Color(0, 0, 0, 0.42), BORDER, 14.0)
 draw_text(Vector2(1153, 53), "Hạ %d quái" % game.kills, 19, TEXT, HORIZONTAL_ALIGNMENT_CENTER, 206.0)

func _draw_weapon_chip() -> void:
 draw_panel(Rect2(24, 100, 470, 34), Color(0, 0, 0, 0.35), BORDER, 12.0)
 draw_text(Vector2(40, 123), "%s %s | Tốc %d | Đánh %d | Kỹ năng %d" % [
  game.weapon_name, game.weapon_rarity, int(round(game.speed)),
  int(round(CombatRules.scaled_damage(game.weapon_damage, game.bonus))),
  int(round(CombatRules.scaled_damage(40.0, game.bonus))),
 ], 15, SUB)

func _draw_notice() -> void:
 if game.notice_time <= 0.0:
  return
 var alpha := clampf(game.notice_time / 0.6, 0.0, 1.0)
 var rect := Rect2(340, 150, 600, 46)
 fill_round(rect, Color(0.05, 0.09, 0.16, 0.85 * alpha), 14.0)
 draw_text(Vector2(640, 181), game.notice, 18, Color(1, 1, 1, alpha), HORIZONTAL_ALIGNMENT_CENTER, 600.0)

func _action_button(pos: Vector2, radius: float, label: String, color: Color, cooldown: float, total: float) -> void:
 fill_round(Rect2(pos - Vector2(radius, radius), Vector2(radius * 2.0, radius * 2.0)), Color(0.06, 0.1, 0.18, 0.55), radius)
 draw_arc(pos, radius - 4.0, 0.0, TAU, 48, color, 5.0)
 if cooldown > 0.0 and total > 0.0:
  var fraction := clampf(cooldown / total, 0.0, 1.0)
  draw_arc(pos, radius * 0.72, -PI / 2.0, -PI / 2.0 + TAU * fraction, 32, Color(0, 0, 0, 0.6), radius * 0.5)
  draw_text(pos + Vector2(0, 8), "%.1f" % cooldown, 24, TEXT, HORIZONTAL_ALIGNMENT_CENTER, radius * 2.0)
 else:
  draw_text(pos + Vector2(0, 8), label, 22, color, HORIZONTAL_ALIGNMENT_CENTER, radius * 2.0)

func _draw_action_buttons() -> void:
 _action_button(game.ATTACK_POS, 82.0, "ĐÁNH", ACCENT, game.attack_cooldown, game.attack_interval)
 _action_button(game.SKILL_POS, 66.0, "KỸ NĂNG", CYAN, game.skill_cooldown, 4.0)

func _draw_hints() -> void:
 draw_text(Vector2(40, 695), "WASD / phím mũi tên: di chuyển • SPACE: đánh • Q: kỹ năng • Giữ nút và kéo để ngắm", 15, SUB)

func _draw_card_overlay() -> void:
 draw_rect(SCREEN, Color(0.03, 0.05, 0.1, 0.85))
 draw_text(Vector2(640, 170), "LÊN CẤP! CHỌN MỘT THẺ", 34, ACCENT, HORIZONTAL_ALIGNMENT_CENTER, 800.0)
 for i in range(game.offered_cards.size()):
  var rect: Rect2 = game.CARD_RECTS[i]
  var card: Dictionary = game.offered_cards[i]
  draw_panel(rect.grow(2), Color("2c4258"), ACCENT_DARK, 18.0, 3.0)
  draw_panel(rect, PANEL, BORDER, 16.0)
  fill_round(Rect2(rect.position + Vector2(0, 0), Vector2(rect.size.x, 10)), ACCENT_DARK, 8.0)
  draw_panel(Rect2(rect.position + Vector2(16, 26), Vector2(40, 40)), PANEL_LIGHT, ACCENT, 10.0)
  draw_text(rect.position + Vector2(16, 55), str(i + 1), 20, ACCENT, HORIZONTAL_ALIGNMENT_CENTER, 40.0)
  draw_text(rect.position + Vector2(70, 56), String(card.title), 21, TEXT)
  draw_text(rect.position + Vector2(22, 120), String(card.detail), 16, SUB, HORIZONTAL_ALIGNMENT_LEFT, rect.size.x - 44.0)

func _draw_finish_banner() -> void:
 var text := "THẮNG!" if game.finish_win else "THUA — Hạ %d quái" % game.kills
 var rect := Rect2(390, 150, 500, 60)
 draw_panel(rect, Color(0.05, 0.09, 0.16, 0.9), ACCENT if game.finish_win else DANGER, 16.0, 3.0)
 draw_text(Vector2(640, 190), text, 30, ACCENT if game.finish_win else DANGER, HORIZONTAL_ALIGNMENT_CENTER, 500.0)
