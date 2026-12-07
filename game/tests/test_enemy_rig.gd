extends GutTest

func test_enemy_rig_builds() -> void:
 var rig = load("res://rigs/enemy_rig.tscn").instantiate()
 add_child_autoqfree(rig)
 var skeleton: Skeleton2D = rig.get_node("Skeleton2D")
 assert_eq(skeleton.get_bone_count(), 7)
 for part in ["body", "arm_l", "arm_r", "leg_l", "leg_r", "tail"]:
  assert_not_null(load("res://sprites/parts_enemy/%s.png" % part), part)
 var player: AnimationPlayer = rig.get_node("AnimationPlayer")
 for anim_name in ["idle", "walk", "hurt", "death", "spawn"]:
  assert_true(player.has_animation(anim_name), anim_name)

func test_enemy_one_shots_recover_to_walk() -> void:
 var rig = load("res://rigs/enemy_rig.tscn").instantiate()
 add_child_autoqfree(rig)
 var player: AnimationPlayer = rig.get_node("AnimationPlayer")
 rig.set_moving(true)
 assert_eq(player.current_animation, "walk")
 rig.play_hurt()
 assert_eq(player.current_animation, "hurt")
 player.advance(0.5)
 assert_eq(player.current_animation, "walk")
 rig.play_death()
 assert_eq(player.current_animation, "death")
 player.advance(1.0)
 assert_eq(player.current_animation, "walk")
 rig.play_spawn()
 assert_eq(player.current_animation, "spawn")
 player.advance(0.5)
 assert_eq(player.current_animation, "walk")
