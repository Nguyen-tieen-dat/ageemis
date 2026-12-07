extends Node2D

const Rules = preload("res://combat_rules.gd")
const Upgrades = preload("res://upgrade_catalog.gd")
const World = preload("res://world_generator.gd")
const ATTACK_POS := Vector2(1140, 585)
const SKILL_POS := Vector2(1000, 535)
const JOY_POS := Vector2(155, 555)
const CARD_RECTS := [Rect2(140, 270, 300, 190), Rect2(490, 270, 300, 190), Rect2(840, 270, 300, 190)]
@onready var joystick = $VirtualJoystick
var offered_cards: Array = []
var attack_interval := 1.0 / 1.42
var weapon_damage := 20.4
var weapon_range := 119.0
var weapon_knockback := 27.0
var weapon_hits := 0
var weapon_name := "VU KHI"
var weapon_rarity := "F"
var weapon_passive := ""
var match_time := 0.0
var mode_id := "survival"
var mode_tier := 0
var target_pos := Vector2.ZERO
var target_hp := 0.0
var target_max_hp := 0.0
var finish_timer := -1.0
var finish_win := false
var enemy_texture: Texture2D
var enemy_texture_flip: Texture2D
var world_root: Node2D
var hero_rig: Node2D

var hero := Vector2.ZERO
var facing := Vector2.RIGHT
var walk_phase := 0.0
var world_time := 0.0
var attack_anim := 0.0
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
 mode_id = RunConfig.mode_id
 mode_tier = RunConfig.mode_tier
 var starter: Dictionary = RunConfig.current_weapon()
 if not starter.is_empty():
  weapon_damage = float(starter.get("damage", 20.4))
  weapon_range = float(starter.get("range_px", 119.0))
  weapon_knockback = float(starter.get("knockback_px", 27.0))
  attack_interval = 1.0 / maxf(0.1, float(starter.get("attacks_per_second", 1.42)))
  weapon_name = String(starter.get("name", "VU KHI")).to_upper()
  weapon_rarity = String(starter.get("rarity_display", "F"))
  weapon_passive = String(starter.get("passive_id", ""))
 if mode_id == "protect":
  target_max_hp = GameRules.PROTECT_TARGET_HP
  target_hp = target_max_hp
  target_pos = Vector2(120.0, -80.0)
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
  player.bus = "SFX"
  add_child(player)
  sound_players.append(player)
 _effect(hero, Color("61dfbc"), 34.0)
 enemy_texture = load("res://sprites/enemy.png")
 enemy_texture_flip = _flipped(enemy_texture)
 texture_filter = TEXTURE_FILTER_NEAREST
 world_root = Node2D.new()
 add_child(world_root)
 hero_rig = load("res://rigs/hero_rig.tscn").instantiate()
 world_root.add_child(hero_rig)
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
 hero_rig.visible = started and not level_pending and finish_timer < 0.0
 if not started or level_pending or finish_timer >= 0.0:
  if finish_timer >= 0.0:
   finish_timer -= delta
   if finish_timer <= 0.0:
    get_tree().change_scene_to_file("res://ui/results.tscn")
    return
  queue_redraw()
  return
 world_time += delta
 match_time += delta
 attack_cooldown = maxf(0.0, attack_cooldown - delta)
 attack_anim = maxf(0.0, attack_anim - delta)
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
 if direction.length() > 0.15:
  facing = direction.normalized()
  walk_phase += delta * 10.0
 hero += direction * speed * delta
 world_root.position = Vector2(640, 360) - hero
 hero_rig.position = hero + Vector2(0, -4)
 hero_rig.scale = Vector2(-0.31 if facing.x < -0.1 else 0.31, 0.31)
 hero_rig.set_moving(direction.length() > 0.15)
 for i in range(enemies.size() - 1, -1, -1):
  if hero.distance_squared_to(enemies[i].pos) > 1800.0 * 1800.0:
   enemies.remove_at(i)
 for e in enemies:
  var diff: Vector2 = hero - e.pos
  if e.knock_time > 0.0:
   var move_time: float = minf(delta, e.knock_time)
   e.pos += e.knock_velocity * move_time
   e.knock_time -= move_time
   continue
  var player_close: bool = diff.length() <= 18.0
  var target_close: bool = mode_id == "protect" and e.pos.distance_to(target_pos) <= 18.0
  if not player_close and not target_close:
   var chase: Vector2 = (target_pos if mode_id == "protect" else hero) - e.pos
   e.pos += chase.normalized() * e.speed * delta
  else:
   e.touch_cd -= delta
   if e.touch_cd <= 0.0:
    e.touch_cd = 0.8
    if player_close:
     hp -= 8.0
     _effect(hero, Color("ff5775"), 30.0)
     _sound("hurt")
     if RunConfig.vibration_enabled():
      Input.vibrate_handheld(50)
    elif target_close:
     target_hp -= 8.0
     _effect(target_pos, Color("ff5775"), 30.0)
     _sound("hurt")
    if hp <= 0.0:
     hp = 0.0
     break
 for i in range(orbs.size() - 1, -1, -1):
  var orb: Dictionary = orbs[i]
  var to_hero: Vector2 = hero - orb.pos
  if to_hero.length() > 1800.0:
   orbs.remove_at(i)
   continue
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
 var state := GameRules.evaluate(mode_id, mode_tier, match_time, kills, hp > 0.0, target_hp > 0.0)
 if state != GameRules.MatchState.PLAYING:
  _finish(state == GameRules.MatchState.WIN)
 queue_redraw()

func _spawn_enemy() -> void:
 if enemies.size() >= 60:
  return
 var side := randi() % 4
 var offset := Vector2.ZERO
 match side:
  0: offset = Vector2(randf_range(-720.0, 720.0), -455.0)
  1: offset = Vector2(randf_range(-720.0, 720.0), 455.0)
  2: offset = Vector2(-740.0, randf_range(-440.0, 440.0))
  _: offset = Vector2(740.0, randf_range(-440.0, 440.0))
 var pos := hero + offset
 enemies.append({"pos": pos, "hp": 35.0, "speed": randf_range(43.0, 68.0), "touch_cd": 0.0, "knock_time": 0.0, "knock_velocity": Vector2.ZERO})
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
 if attack_cooldown > 0.0 or finish_timer >= 0.0 or level_pending:
  return
 var index := _closest_target(weapon_range, aim)
 if index < 0:
  _sound("no_target")
  _effect(hero, Color("d2d8ee"), 20.0)
  return
 attack_cooldown = attack_interval
 attack_anim = 0.25
 hero_rig.trigger_attack()
 _sound("attack")
 var target: Vector2 = enemies[index].pos
 var strike_direction := (target - hero).normalized()
 facing = strike_direction
 weapon_hits += 1
 var passive_multiplier := 1.3 if weapon_passive == "P01" and weapon_hits % 4 == 0 else 1.0
 _effect(hero.lerp(target, 0.5), Color("ffe08a"), 45.0)
 _damage(index, Rules.scaled_damage(weapon_damage, bonus) * passive_multiplier, strike_direction * weapon_knockback)

func _skill_center(aim: Vector2) -> Vector2:
 if aim.length() > 0.2:
  return hero + aim.limit_length(1.0) * 190.0
 var index := _closest_target(210.0)
 if index >= 0:
  return enemies[index].pos
 return hero

func _skill(aim: Vector2) -> void:
 if skill_cooldown > 0.0 or finish_timer >= 0.0 or level_pending:
  return
 skill_cooldown = 4.0
 var center := _skill_center(aim)
 _sound("skill")
 _effect(center, Color("c986ff"), 150.0)
 for i in range(enemies.size() - 1, -1, -1):
  if center.distance_to(enemies[i].pos) <= 140.0:
   _damage(i, Rules.scaled_damage(40.0, bonus))

func _damage(index: int, amount: float, knockback: Vector2 = Vector2.ZERO) -> void:
 if index < 0 or index >= enemies.size():
  return
 var e: Dictionary = enemies[index]
 e.hp -= amount
 if knockback.length_squared() > 0.0:
  e.knock_velocity = knockback / 0.15
  e.knock_time = 0.15
 floating_numbers.append({"pos": e.pos + Vector2(-12, -24), "value": int(round(amount)), "time": 0.8})
 _effect(e.pos, Color("ffd591"), 32.0)
 _sound("hit")
 if e.hp <= 0.0:
  kills += 1
  _sound("enemy_die")
  orbs.append({"pos": e.pos})
  _effect(e.pos, Color("ff765a"), 50.0)
  enemies.remove_at(index)

func _finish(win: bool) -> void:
 if finish_timer >= 0.0:
  return
 finish_timer = 1.2
 finish_win = win
 _set_joystick_active(false)
 RunConfig.record_result(win, kills, match_time, level)
 if win:
  _sound("select")
 else:
  _sound("death")
  _effect(hero, Color("ff944e"), 90.0)

func _objective_progress() -> String:
 var goal := GameRules.goal_value(mode_id, mode_tier)
 if GameRules.is_kill_goal(mode_id):
  return "DA HA %d/%d" % [kills, int(goal)]
 var progress := "%s/%s" % [GameRules.clock_text(match_time), GameRules.clock_text(goal)]
 if mode_id == "protect":
  progress += " | MUC TIEU %d HP" % int(maxf(0.0, target_hp))
 return progress

func _choose_card(index: int) -> void:
 if not level_pending:
  return
 if index < 0 or index >= offered_cards.size():
  return
 match offered_cards[index].id:
  "damage":
   bonus += 0.25
   notice = "SAT THUONG +25%% | DANH: %d | SKILL: %d" % [int(round(Rules.scaled_damage(weapon_damage, bonus))), int(round(Rules.scaled_damage(40.0, bonus)))]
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

func _flipped(texture: Texture2D) -> Texture2D:
 if texture == null:
  return null
 var image := texture.get_image()
 image.flip_x()
 return ImageTexture.create_from_image(image)

func _draw_actor(texture: Texture2D, flipped: Texture2D, pos: Vector2, size: Vector2, flip: bool, squash: float, fallback: Color) -> void:
 draw_circle(pos + Vector2(0, size.y * 0.42), size.x * 0.30, Color(0, 0, 0, 0.3))
 var draw_size := Vector2(size.x, size.y * squash)
 var top_left := pos - Vector2(draw_size.x * 0.5, draw_size.y * 0.78)
 if texture == null:
  draw_rect(Rect2(top_left, draw_size), fallback)
  return
 draw_texture_rect(flipped if flip else texture, Rect2(top_left, draw_size), false)

func _draw_world() -> void:
 var tile_w: float = World.TILE_WIDTH
 var tile_h: float = World.TILE_HEIGHT
 var first_row := floori((hero.y - 360.0) / tile_h) - 2
 var last_row := floori((hero.y + 360.0) / tile_h) + 2
 var first_col := floori((hero.x - 640.0) / tile_w) - 2
 var last_col := floori((hero.x + 640.0) / tile_w) + 2
 for row in range(first_row, last_row + 1):
  for col in range(first_col, last_col + 1):
   var center := Vector2(col * tile_w + posmod(row, 2) * tile_w * 0.5, row * tile_h)
   var points := PackedVector2Array([center + Vector2(0, -24), center + Vector2(36, 0), center + Vector2(0, 24), center + Vector2(-36, 0)])
   var variation: int = World.variation(col, row)
   var color := Color("618c82") if variation % 2 == 0 else Color("527c76")
   if World.is_street(col, row):
    color = Color("718989") if variation % 2 == 0 else Color("627d7d")
   draw_colored_polygon(points, color)
   if variation == 1 and not World.is_street(col, row):
    draw_rect(Rect2(center + Vector2(-4, -5), Vector2(8, 10)), Color("b2c98d"))

func _draw() -> void:
 draw_rect(Rect2(0, 0, 1280, 720), Color("1c3340"))
 # Camera moves the world; the controls remain in fixed screen coordinates.
 draw_set_transform(Vector2(640, 360) - hero)
 _draw_world()
 for orb in orbs:
  draw_circle(orb.pos, 6.0, Color("81f1ff"))
 if mode_id == "protect":
  draw_rect(Rect2(target_pos + Vector2(-18, -26), Vector2(36, 40)), Color("d9c27a"))
  draw_rect(Rect2(target_pos + Vector2(-12, -20), Vector2(24, 14)), Color("8a7340"))
  draw_rect(Rect2(target_pos + Vector2(-22, -38), Vector2(44, 8)), Color("22303c"))
  draw_rect(Rect2(target_pos + Vector2(-22, -50), Vector2(44.0 * clampf(target_hp / maxf(1.0, target_max_hp), 0.0, 1.0), 8.0)), Color("6fe08a"))
 for e in enemies:
  var wobble := sin(world_time * 6.0 + e.pos.x * 0.01) * 2.0
  var squash := 0.82 if e.knock_time > 0.0 else 1.0
  _draw_actor(enemy_texture, enemy_texture_flip, e.pos + Vector2(0, wobble - 4.0), Vector2(54, 54), e.pos.x > hero.x, squash, Color("ee795a"))
 draw_circle(hero + Vector2(0, 12), 15.0, Color(0, 0, 0, 0.3))
 if attack_anim > 0.0:
  draw_line(hero, hero + facing * 35.0 + Vector2(0, -8), Color("ffe08a"), 6.0)
 for effect in effects:
  var fraction: float = effect.time / effect.total
  var c: Color = effect.color
  c.a = fraction
  var ring_radius: float = effect.radius * (1.0 - 0.5 * fraction)
  draw_arc(effect.pos, ring_radius, 0.0, TAU, 24, c, 3.0)
  for n in range(4):
   var ray := Vector2.RIGHT.rotated(n * PI / 2.0 + 0.4)
   draw_line(effect.pos + ray * ring_radius * 0.7, effect.pos + ray * ring_radius * 1.1, c, 2.0)
 if action_finger != -1 and started and not level_pending and finish_timer < 0.0:
  if action_name == "skill":
   var preview := _skill_center(aim_dir)
   draw_line(hero, preview, Color("ffe08a"), 5.0)
   draw_circle(preview, 140.0, Color(0.8, 0.25, 1.0, 0.32))
   draw_arc(preview, 140.0, 0.0, TAU, 64, Color("ffffff"), 5.0)
   draw_circle(preview, 8.0, Color("ffffff"))
   draw_line(preview + Vector2(-18, 0), preview + Vector2(18, 0), Color("ffffff"), 3.0)
   draw_line(preview + Vector2(0, -18), preview + Vector2(0, 18), Color("ffffff"), 3.0)
  elif aim_dir.length() > 0.2:
   draw_line(hero, hero + aim_dir.normalized() * weapon_range, Color("ffe08a"), 5.0)
 for number in floating_numbers:
  draw_string(ThemeDB.fallback_font, number.pos, str(number.value), HORIZONTAL_ALIGNMENT_LEFT, -1, 22, Color("fff3a3"))
 draw_set_transform(Vector2.ZERO)
 if action_finger != -1 and action_name == "skill" and started and not level_pending and finish_timer < 0.0:
  var action_text := "THA DE TUNG SKILL" if skill_cooldown <= 0.0 else "DANG HOI CHIEU"
  draw_string(ThemeDB.fallback_font, Vector2(450, 145), action_text, HORIZONTAL_ALIGNMENT_LEFT, -1, 25, Color.WHITE)
 _button(ATTACK_POS, 65.0, "DANH", Color("ffad62"), attack_cooldown)
 _button(SKILL_POS, 52.0, "SKILL", Color("c692ff"), skill_cooldown)
 var font := ThemeDB.fallback_font
 draw_string(font, Vector2(45, 38), "HP %d/%d    CAP %d    XP %d/%d    HA %d" % [int(hp), int(max_hp), level, xp, Rules.xp_needed(level), kills], HORIZONTAL_ALIGNMENT_LEFT, -1, 24, Color.WHITE)
 draw_string(font, Vector2(45, 66), "%s %s | TOC %d | DANH %d | SKILL %d" % [weapon_name, weapon_rarity, int(round(speed)), int(round(Rules.scaled_damage(weapon_damage, bonus))), int(round(Rules.scaled_damage(40.0, bonus)))], HORIZONTAL_ALIGNMENT_LEFT, -1, 18, Color("8ef0d4"))
 draw_string(font, Vector2(760, 38), GameRules.objective_text(mode_id, mode_tier), HORIZONTAL_ALIGNMENT_LEFT, -1, 22, Color("fff0a0"))
 draw_string(font, Vector2(760, 66), _objective_progress(), HORIZONTAL_ALIGNMENT_LEFT, -1, 18, Color("8ef0d4"))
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
 if finish_timer >= 0.0:
  draw_rect(Rect2(0, 0, 1280, 720), Color(0.08, 0.02, 0.08, 0.8))
  var end_text := "THANG!" if finish_win else "THUA - HA %d QUAI" % kills
  draw_string(font, Vector2(440, 320), end_text, HORIZONTAL_ALIGNMENT_LEFT, -1, 35, Color.WHITE)
  draw_string(font, Vector2(420, 380), "CHUYEN SANG MAN HINH KET QUA...", HORIZONTAL_ALIGNMENT_LEFT, -1, 20, Color("ffd38b"))
 if not started:
  draw_rect(Rect2(0, 0, 1280, 720), Color(0.04, 0.07, 0.13, 0.88))
  draw_string(font, Vector2(370, 235), "AGEEMIS", HORIZONTAL_ALIGNMENT_LEFT, -1, 48, Color("a6f5d9"))
  draw_string(font, Vector2(300, 310), "DI CHUYEN, DANH QUAI VA CHON THE NANG CAP", HORIZONTAL_ALIGNMENT_LEFT, -1, 22, Color.WHITE)
  draw_rect(Rect2(435, 385, 410, 82), Color("416e84"))
  draw_rect(Rect2(435, 385, 410, 82), Color("a6f5d9"), false, 3.0)
  draw_string(font, Vector2(525, 438), "CHAM DE BAT DAU", HORIZONTAL_ALIGNMENT_LEFT, -1, 26, Color.WHITE)

func _button(pos: Vector2, radius: float, label: String, color: Color, cooldown: float) -> void:
 draw_circle(pos, radius, Color(0.1, 0.13, 0.2, 0.75))
 draw_arc(pos, radius, 0.0, TAU, 36, color, 4.0)
 var title := label if cooldown <= 0.0 else "%.1f" % cooldown
 draw_string(ThemeDB.fallback_font, pos + Vector2(-28, 7), title, HORIZONTAL_ALIGNMENT_LEFT, -1, 18, Color.WHITE)
