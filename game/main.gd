extends Node2D

const Rules = preload("res://combat_rules.gd")
const Upgrades = preload("res://upgrade_catalog.gd")
const ATTACK_POS := Vector2(1140, 585)
const SKILL_POS := Vector2(1000, 535)
const JOY_POS := Vector2(155, 555)
const ARENA := Rect2(38, 85, 1204, 580)
const CARD_RECTS := [Rect2(140, 270, 300, 190), Rect2(490, 270, 300, 190), Rect2(840, 270, 300, 190)]
@onready var joystick = $VirtualJoystick
var offered_cards: Array = []
var attack_interval := 0.30

var hero := Vector2(640, 360)
var action_finger := -1
var action_name := ""
var action_origin := Vector2.ZERO
var aim_dir := Vector2.ZERO
var started := false
var hp := 100.0
var max_hp := 100.0
var speed := 190.0
var bonus := 0.0
var xp := 0
var level := 1
var kills := 0
var spawn_timer := 0.7
var attack_cooldown := 0.0
var skill_cooldown := 0.0
var footstep_timer := 0.0
var level_pending := false
var game_over := false
var enemies: Array[Dictionary] = []
var orbs: Array[Dictionary] = []
var effects: Array[Dictionary] = []
var floating_numbers: Array[Dictionary] = []
var notice := ""
var notice_time := 0.0
var sounds := {}
var sound_players: Array[AudioStreamPlayer] = []

func _ready() -> void:
 randomize()
 _set_joystick_active(false)
 for pair in [["ui_up", KEY_W], ["ui_down", KEY_S], ["ui_left", KEY_A], ["ui_right", KEY_D]]:
  var key := InputEventKey.new()
  key.physical_keycode = pair[1]
  InputMap.action_add_event(pair[0], key)
 for name in ["attack", "skill", "hit", "pickup", "level", "select", "hurt", "death"]:
  sounds[name] = load("res://audio/" + name + ".wav")
 for name in ["enemy_spawn", "enemy_die", "step", "no_target", "skill_ready"]:
  sounds[name] = load("res://audio/" + name + ".ogg")
 for i in range(6):
  var player := AudioStreamPlayer.new()
  add_child(player)
  sound_players.append(player)
 _effect(hero, Color("61dfbc"), 34.0)
 queue_redraw()

func _set_joystick_active(active: bool) -> void:
 joystick.set_process_input(active)
 joystick.visible = active
 if not active:
  joystick._reset()

func _sound(name: String) -> void:
 var playing_same := 0
 for player in sound_players:
  if player.playing and player.get_meta("effect_name", "") == name:
   playing_same += 1
 if playing_same >= 2 or not sounds.has(name):
  return
 for player in sound_players:
  if not player.playing:
   player.set_meta("effect_name", name)
   player.stream = sounds[name]
   player.volume_db = -10.0
   player.play()
   return

func _effect(pos: Vector2, color: Color, radius: float) -> void:
 if effects.size() >= 40:
  return
 effects.append({"pos": pos, "color": color, "radius": radius, "time": 0.30, "total": 0.30})

func _process(delta: float) -> void:
 if not started or level_pending or game_over:
  queue_redraw()
  return
 attack_cooldown = maxf(0.0, attack_cooldown - delta)
 var skill_was_cooling := skill_cooldown > 0.0
 skill_cooldown = maxf(0.0, skill_cooldown - delta)
 if skill_was_cooling and skill_cooldown <= 0.0:
  _sound("skill_ready")
  _effect(hero, Color("c986ff"), 36.0)
 notice_time = maxf(0.0, notice_time - delta)
 for i in range(floating_numbers.size() - 1, -1, -1):
  floating_numbers[i].time -= delta
  floating_numbers[i].pos += Vector2(0, -42) * delta
  if floating_numbers[i].time <= 0.0:
   floating_numbers.remove_at(i)
 spawn_timer -= delta
 if spawn_timer <= 0.0:
  _spawn_enemy()
  spawn_timer = maxf(0.35, 1.1 - kills * 0.003)
 var keyboard := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
 var joystick_direction: Vector2 = joystick.output
 var direction := joystick_direction if joystick_direction.length() > 0.05 else keyboard
 footstep_timer = maxf(0.0, footstep_timer - delta)
 if direction.length() > 0.15 and footstep_timer <= 0.0:
  footstep_timer = 0.32
  _sound("step")
  _effect(hero + Vector2(0, 13), Color("b4d6a4"), 13.0)
 hero += direction * speed * delta
 hero.x = clampf(hero.x, ARENA.position.x + 12.0, ARENA.end.x - 12.0)
 hero.y = clampf(hero.y, ARENA.position.y + 12.0, ARENA.end.y - 12.0)
 for e in enemies:
  var diff: Vector2 = hero - e.pos
  if diff.length() > 18.0:
   e.pos += diff.normalized() * e.speed * delta
  else:
   e.touch_cd -= delta
   if e.touch_cd <= 0.0:
    hp -= 8.0
    e.touch_cd = 0.8
    _effect(hero, Color("ff5775"), 30.0)
    _sound("hurt")
    if hp <= 0.0:
     hp = 0.0
     game_over = true
     _set_joystick_active(false)
     _sound("death")
     _effect(hero, Color("ff944e"), 90.0)
     break
 for i in range(orbs.size() - 1, -1, -1):
  var orb: Dictionary = orbs[i]
  var to_hero: Vector2 = hero - orb.pos
  if to_hero.length() < 90.0:
   orb.pos += to_hero.normalized() * 250.0 * delta
  if hero.distance_to(orb.pos) < 20.0:
   orbs.remove_at(i)
   xp += 1
   _sound("pickup")
   _effect(hero, Color("73eaff"), 22.0)
   if xp >= Rules.xp_needed(level):
    xp -= Rules.xp_needed(level)
    level += 1
    offered_cards = Upgrades.draw_three()
    level_pending = true
    _set_joystick_active(false)
    _sound("level")
    _effect(hero, Color("ffe577"), 75.0)
    break
 for i in range(effects.size() - 1, -1, -1):
  effects[i].time -= delta
  if effects[i].time <= 0.0:
   effects.remove_at(i)
 queue_redraw()

func _spawn_enemy() -> void:
 if enemies.size() >= 60:
  return
 var side := randi() % 4
 var pos := Vector2.ZERO
 match side:
  0: pos = Vector2(randf_range(ARENA.position.x, ARENA.end.x), ARENA.position.y)
  1: pos = Vector2(randf_range(ARENA.position.x, ARENA.end.x), ARENA.end.y)
  2: pos = Vector2(ARENA.position.x, randf_range(ARENA.position.y, ARENA.end.y))
  _: pos = Vector2(ARENA.end.x, randf_range(ARENA.position.y, ARENA.end.y))
 enemies.append({"pos": pos, "hp": 35.0, "speed": randf_range(43.0, 68.0), "touch_cd": 0.0})
 _sound("enemy_spawn")
 _effect(pos, Color("ff9f75"), 25.0)

func _closest_target(range_limit: float, aim: Vector2 = Vector2.ZERO) -> int:
 var best := -1
 var best_score := INF
 for i in range(enemies.size()):
  var diff: Vector2 = enemies[i].pos - hero
  if diff.length() > range_limit:
   continue
  if aim.length() > 0.2 and diff.normalized().dot(aim.normalized()) < 0.4:
   continue
  var score := diff.length_squared()
  if score < best_score:
   best_score = score
   best = i
 return best

func _attack(aim: Vector2) -> void:
 if attack_cooldown > 0.0 or game_over or level_pending:
  return
 var index := _closest_target(265.0, aim)
 if index < 0:
  _sound("no_target")
  _effect(hero, Color("d2d8ee"), 20.0)
  return
 attack_cooldown = attack_interval
 _sound("attack")
 var target: Vector2 = enemies[index].pos
 _effect(hero.lerp(target, 0.5), Color("ffe08a"), 45.0)
 _damage(index, Rules.scaled_damage(18.0, bonus))

func _skill_center(aim: Vector2) -> Vector2:
 if aim.length() > 0.2:
  var target := hero + aim.limit_length(1.0) * 190.0
  target.x = clampf(target.x, ARENA.position.x, ARENA.end.x)
  target.y = clampf(target.y, ARENA.position.y, ARENA.end.y)
  return target
 var index := _closest_target(210.0)
 if index >= 0:
  return enemies[index].pos
 return hero

func _skill(aim: Vector2) -> void:
 if skill_cooldown > 0.0 or game_over or level_pending:
  return
 skill_cooldown = 4.0
 var center := _skill_center(aim)
 _sound("skill")
 _effect(center, Color("c986ff"), 150.0)
 for i in range(enemies.size() - 1, -1, -1):
  if center.distance_to(enemies[i].pos) <= 140.0:
   _damage(i, Rules.scaled_damage(40.0, bonus))

func _damage(index: int, amount: float) -> void:
 if index < 0 or index >= enemies.size():
  return
 var e: Dictionary = enemies[index]
 e.hp -= amount
 floating_numbers.append({"pos": e.pos + Vector2(-12, -24), "value": int(round(amount)), "time": 0.8})
 _effect(e.pos, Color("ffd591"), 32.0)
 _sound("hit")
 if e.hp <= 0.0:
  kills += 1
  _sound("enemy_die")
  orbs.append({"pos": e.pos})
  _effect(e.pos, Color("ff765a"), 50.0)
  enemies.remove_at(index)

func _choose_card(index: int) -> void:
 if not level_pending:
  return
 if index < 0 or index >= offered_cards.size():
  return
 match offered_cards[index].id:
  "damage":
   bonus += 0.25
   notice = "SAT THUONG +25%% | DANH: %d | SKILL: %d" % [int(round(Rules.scaled_damage(18.0, bonus))), int(round(Rules.scaled_damage(40.0, bonus)))]
  "speed":
   speed *= 1.15
   notice = "TOC DO +15%% | TOC DO HIEN TAI: %d" % int(round(speed))
  "heal":
   hp = minf(max_hp, hp + 25.0)
   notice = "HOI MAU | HP: %d/%d" % [int(hp), int(max_hp)]
  "max_hp":
   max_hp += 20.0
   hp = minf(max_hp, hp + 20.0)
   notice = "MAU TOI DA +20 | HP: %d/%d" % [int(hp), int(max_hp)]
  "attack_rate":
   attack_interval = maxf(0.10, attack_interval * 0.85)
   notice = "DANH NHANH HON | CHO: %.2f GIAY" % attack_interval
 notice_time = 2.5
 level_pending = false
 _set_joystick_active(true)
 _sound("select")
 _effect(hero, Color("fff2ae"), 55.0)

func _input(event: InputEvent) -> void:
 if event is InputEventKey and event.pressed and not event.echo:
  if not started and event.keycode in [KEY_ENTER, KEY_SPACE]:
   started = true
   _set_joystick_active(true)
   _sound("select")
   return
  if level_pending and event.keycode in [KEY_1, KEY_2, KEY_3]:
   _choose_card(event.keycode - KEY_1)
  elif game_over and event.keycode == KEY_R:
   get_tree().reload_current_scene()
  elif event.keycode == KEY_SPACE:
   _attack(Vector2.ZERO)
  elif event.keycode == KEY_Q:
   _skill(Vector2.ZERO)
 if event is InputEventScreenTouch:
  if event.pressed:
   _touch_down(event.index, event.position)
  else:
   _touch_up(event.index, event.position)
 if event is InputEventScreenDrag:
  _touch_move(event.index, event.position)

func _touch_down(id: int, pos: Vector2) -> void:
 if not started:
  started = true
  _set_joystick_active(true)
  _sound("select")
  return
 if level_pending:
  for i in range(3):
   if CARD_RECTS[i].has_point(pos):
    _choose_card(i)
    return
 if game_over:
  get_tree().reload_current_scene()
  return
 if pos.distance_to(ATTACK_POS) < 88.0 and action_finger == -1:
  action_finger = id
  action_name = "attack"
  action_origin = pos
  aim_dir = Vector2.ZERO
 elif pos.distance_to(SKILL_POS) < 75.0 and action_finger == -1:
  action_finger = id
  action_name = "skill"
  action_origin = pos
  aim_dir = Vector2.ZERO

func _touch_move(id: int, pos: Vector2) -> void:
 if id == action_finger:
  var drag := pos - action_origin
  aim_dir = drag.limit_length(80.0) / 80.0 if drag.length() > 16.0 else Vector2.ZERO

func _touch_up(id: int, pos: Vector2) -> void:
 if id == action_finger:
  _touch_move(id, pos)
  if action_name == "attack":
   _attack(aim_dir)
  else:
   _skill(aim_dir)
  action_finger = -1
  aim_dir = Vector2.ZERO

func _draw() -> void:
 draw_rect(Rect2(0, 0, 1280, 720), Color("12182d"))
 draw_rect(ARENA, Color("486d6b"))
 # Diamond tiles suggest an isometric street without changing 2D movement.
 for row in range(12):
  for col in range(17):
   var tile_center := Vector2(75 + col * 72 + (row % 2) * 36, 112 + row * 48)
   var tile := PackedVector2Array([tile_center + Vector2(0, -24), tile_center + Vector2(36, 0), tile_center + Vector2(0, 24), tile_center + Vector2(-36, 0)])
   var tile_color := Color("557d76") if (row + col) % 2 == 0 else Color("4b726f")
   draw_colored_polygon(tile, tile_color)
 draw_rect(Rect2(38, 85, 1204, 580), Color("b5d4b6"), false, 3.0)
 for orb in orbs:
  draw_circle(orb.pos, 6.0, Color("81f1ff"))
 for e in enemies:
  draw_circle(e.pos + Vector2(0, 5), 17.0, Color(0, 0, 0, 0.3))
  draw_circle(e.pos, 15.0, Color("ee795a"))
  draw_circle(e.pos + Vector2(-5, -3), 3.0, Color("341f3c"))
  draw_circle(e.pos + Vector2(5, -3), 3.0, Color("341f3c"))
 draw_circle(hero + Vector2(0, 6), 18.0, Color(0, 0, 0, 0.3))
 draw_circle(hero, 16.0, Color("67e2bc"))
 draw_circle(hero + Vector2(5, -4), 4.0, Color("132a3b"))
 for effect in effects:
  var fraction: float = effect.time / effect.total
  var c: Color = effect.color
  c.a = fraction
  var ring_radius: float = effect.radius * (1.0 - 0.5 * fraction)
  draw_arc(effect.pos, ring_radius, 0.0, TAU, 24, c, 3.0)
  for n in range(4):
   var ray := Vector2.RIGHT.rotated(n * PI / 2.0 + 0.4)
   draw_line(effect.pos + ray * ring_radius * 0.7, effect.pos + ray * ring_radius * 1.1, c, 2.0)
 if action_finger != -1 and started and not level_pending and not game_over:
  if action_name == "skill":
   var preview := _skill_center(aim_dir)
   draw_line(hero, preview, Color("ffe08a"), 5.0)
   draw_circle(preview, 140.0, Color(0.8, 0.25, 1.0, 0.32))
   draw_arc(preview, 140.0, 0.0, TAU, 64, Color("ffffff"), 5.0)
   draw_circle(preview, 8.0, Color("ffffff"))
   draw_line(preview + Vector2(-18, 0), preview + Vector2(18, 0), Color("ffffff"), 3.0)
   draw_line(preview + Vector2(0, -18), preview + Vector2(0, 18), Color("ffffff"), 3.0)
   var action_text := "THA DE TUNG SKILL" if skill_cooldown <= 0.0 else "DANG HOI CHIEU"
   draw_string(ThemeDB.fallback_font, Vector2(450, 145), action_text, HORIZONTAL_ALIGNMENT_LEFT, -1, 25, Color.WHITE)
  elif aim_dir.length() > 0.2:
   draw_line(hero, hero + aim_dir.normalized() * 265.0, Color("ffe08a"), 5.0)
 _button(ATTACK_POS, 65.0, "DANH", Color("ffad62"), attack_cooldown)
 _button(SKILL_POS, 52.0, "SKILL", Color("c692ff"), skill_cooldown)
 var font := ThemeDB.fallback_font
 draw_string(font, Vector2(45, 38), "HP %d/%d    CAP %d    XP %d/%d    HA %d" % [int(hp), int(max_hp), level, xp, Rules.xp_needed(level), kills], HORIZONTAL_ALIGNMENT_LEFT, -1, 24, Color.WHITE)
 draw_string(font, Vector2(45, 66), "TOC DO %d | DANH %d | SKILL %d" % [int(round(speed)), int(round(Rules.scaled_damage(18.0, bonus))), int(round(Rules.scaled_damage(40.0, bonus)))], HORIZONTAL_ALIGNMENT_LEFT, -1, 18, Color("8ef0d4"))
 for number in floating_numbers:
  draw_string(font, number.pos, str(number.value), HORIZONTAL_ALIGNMENT_LEFT, -1, 22, Color("fff3a3"))
 if notice_time > 0.0:
  draw_string(font, Vector2(375, 105), notice, HORIZONTAL_ALIGNMENT_LEFT, -1, 19, Color("fff1a4"))
 draw_string(font, Vector2(40, 705), "WASD / phim mui ten | SPACE: danh | Q: skill | 1-3: chon the", HORIZONTAL_ALIGNMENT_LEFT, -1, 16, Color("a5b7c4"))
 if level_pending:
  draw_rect(Rect2(0, 0, 1280, 720), Color(0.02, 0.04, 0.1, 0.82))
  draw_string(font, Vector2(410, 210), "LEN CAP! CHON MOT THE", HORIZONTAL_ALIGNMENT_LEFT, -1, 32, Color("fff0a0"))
  for i in range(3):
   draw_rect(CARD_RECTS[i], Color("384d6d"))
   draw_rect(CARD_RECTS[i], Color("a7d6d2"), false, 3.0)
   draw_string(font, CARD_RECTS[i].position + Vector2(18, 70), offered_cards[i].title, HORIZONTAL_ALIGNMENT_LEFT, -1, 18, Color.WHITE)
   draw_string(font, CARD_RECTS[i].position + Vector2(18, 120), offered_cards[i].detail, HORIZONTAL_ALIGNMENT_LEFT, 265, 13, Color("c8e1d8"))
 if game_over:
  draw_rect(Rect2(0, 0, 1280, 720), Color(0.08, 0.02, 0.08, 0.8))
  draw_string(font, Vector2(470, 320), "THUA - HA %d QUAI" % kills, HORIZONTAL_ALIGNMENT_LEFT, -1, 35, Color.WHITE)
  draw_string(font, Vector2(420, 380), "CHAM MAN HINH HOAC BAM R DE CHOI LAI", HORIZONTAL_ALIGNMENT_LEFT, -1, 20, Color("ffd38b"))
 if not started:
  draw_rect(Rect2(0, 0, 1280, 720), Color(0.04, 0.07, 0.13, 0.88))
  draw_string(font, Vector2(370, 235), "ROGUELIKE: BAN THU", HORIZONTAL_ALIGNMENT_LEFT, -1, 48, Color("a6f5d9"))
  draw_string(font, Vector2(300, 310), "DI CHUYEN, DANH QUAI VA CHON THE NANG CAP", HORIZONTAL_ALIGNMENT_LEFT, -1, 22, Color.WHITE)
  draw_rect(Rect2(435, 385, 410, 82), Color("416e84"))
  draw_rect(Rect2(435, 385, 410, 82), Color("a6f5d9"), false, 3.0)
  draw_string(font, Vector2(525, 438), "CHAM DE BAT DAU", HORIZONTAL_ALIGNMENT_LEFT, -1, 26, Color.WHITE)

func _button(pos: Vector2, radius: float, label: String, color: Color, cooldown: float) -> void:
 draw_circle(pos, radius, Color(0.1, 0.13, 0.2, 0.75))
 draw_arc(pos, radius, 0.0, TAU, 36, color, 4.0)
 var title := label if cooldown <= 0.0 else "%.1f" % cooldown
 draw_string(ThemeDB.fallback_font, pos + Vector2(-28, 7), title, HORIZONTAL_ALIGNMENT_LEFT, -1, 18, Color.WHITE)
