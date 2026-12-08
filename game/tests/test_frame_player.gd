extends GutTest

func test_motion_files_load() -> void:
 for base in ["res://sprites/frames/hero/hero", "res://sprites/frames/enemy_imp/enemy_imp"]:
  var player = load("res://rigs/frame_player.gd").new()
  add_child_autoqfree(player)
  player.load_motion(base)
  for action_name in ["idle", "attack", "hit", "down"]:
   assert_true(player.frames.has(action_name), base + " " + action_name)
  assert_gt(player.frames["idle"].size(), 1, base)

func test_one_shots_return_to_idle() -> void:
 var player = load("res://rigs/frame_player.gd").new()
 add_child_autoqfree(player)
 player.load_motion("res://sprites/frames/hero/hero")
 var finished_actions: Array = []
 player.finished.connect(func(action): finished_actions.append(action))
 player.trigger_attack()
 assert_eq(player._action, "attack")
 player._process(0.5)
 assert_eq(player._action, "idle")
 assert_true("attack" in finished_actions)
 player.trigger_hurt()
 player._process(0.5)
 assert_eq(player._action, "idle")
 player.play_death()
 player._process(0.5)
 assert_eq(player._action, "idle")
 assert_true("down" in finished_actions)

func test_moving_switches_to_walk_loop() -> void:
 var player = load("res://rigs/frame_player.gd").new()
 add_child_autoqfree(player)
 player.load_motion("res://sprites/frames/hero/hero")
 player.set_moving(true)
 assert_eq(player._action, "walk")
 player.trigger_attack()
 assert_eq(player._action, "attack")
 player._process(1.0)
 assert_eq(player._action, "walk")
 player.set_moving(false)
 assert_eq(player._action, "idle")

func test_flip_and_frame_advance() -> void:
 var player = load("res://rigs/frame_player.gd").new()
 add_child_autoqfree(player)
 player.load_motion("res://sprites/frames/enemy_imp/enemy_imp")
 var first = player._sprite.texture
 player._process(0.25)
 assert_ne(player._sprite.texture, first)
 player.flip = true
 player._apply()
 assert_true(player._sprite.flip_h)
