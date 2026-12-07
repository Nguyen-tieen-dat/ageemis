extends GutTest

func test_rig_builds_skeleton_and_parts() -> void:
 var rig = load("res://rigs/hero_rig.tscn").instantiate()
 add_child_autoqfree(rig)
 var skeleton: Skeleton2D = rig.get_node("Skeleton2D")
 assert_eq(skeleton.get_bone_count(), 7)
 var paths := {
  "head": "Hips/Torso/Head/head",
  "torso": "Hips/Torso/torso",
  "arm_back": "Hips/Torso/ArmL/arm_back",
  "arm_sword": "Hips/Torso/ArmR/arm_sword",
  "leg_l": "Hips/LegL/leg_l",
  "leg_r": "Hips/LegR/leg_r",
 }
 for part in paths:
  assert_not_null(load("res://sprites/parts/%s.png" % part), part)
  var sprite := skeleton.get_node_or_null(paths[part])
  assert_not_null(sprite, part)
  assert_true(sprite is Sprite2D, part)

func test_animations_play_and_recover() -> void:
 var rig = load("res://rigs/hero_rig.tscn").instantiate()
 add_child_autoqfree(rig)
 var player: AnimationPlayer = rig.get_node("AnimationPlayer")
 for anim_name in ["idle", "walk", "attack", "hurt", "death", "levelup"]:
  assert_true(player.has_animation(anim_name), anim_name)
 rig.set_moving(true)
 assert_eq(player.current_animation, "walk")
 rig.set_moving(false)
 assert_eq(player.current_animation, "idle")
 rig.trigger_attack()
 assert_eq(player.current_animation, "attack")
 player.advance(1.0)
 assert_eq(player.current_animation, "idle")
 rig.trigger_hurt()
 assert_eq(player.current_animation, "hurt")
 player.advance(1.0)
 rig.play_death()
 assert_eq(player.current_animation, "death")
 player.advance(1.0)
 assert_eq(player.current_animation, "idle")
 rig.play_levelup()
 assert_eq(player.current_animation, "levelup")
 player.advance(1.0)
 assert_eq(player.current_animation, "idle")

func test_attack_keyframes_reach_slash_angle() -> void:
 var rig = load("res://rigs/hero_rig.tscn").instantiate()
 add_child_autoqfree(rig)
 var player: AnimationPlayer = rig.get_node("AnimationPlayer")
 var anim: Animation = player.get_animation("attack")
 assert_gt(anim.length, 0.3)
 var arm_track := -1
 for i in range(anim.get_track_count()):
  if String(anim.track_get_path(i)).ends_with("ArmR:rotation"):
   arm_track = i
 assert_ne(arm_track, -1)
 var max_angle := 0.0
 for i in range(anim.track_get_key_count(arm_track)):
  max_angle = maxf(max_angle, absf(float(anim.track_get_key_value(arm_track, i))))
 assert_gt(max_angle, deg_to_rad(40.0))
