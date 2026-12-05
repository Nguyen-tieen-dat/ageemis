extends GutTest

func test_xp_progression() -> void:
 assert_eq(CombatRules.xp_needed(1), 5)
 assert_eq(CombatRules.xp_needed(2), 8)

func test_range_boundary() -> void:
 assert_true(CombatRules.valid_target(Vector2.ZERO, Vector2(3, 4), 5.0))
 assert_false(CombatRules.valid_target(Vector2.ZERO, Vector2(3, 4), 4.9))

func test_damage() -> void:
 assert_almost_eq(CombatRules.scaled_damage(20.0, 0.5), 30.0, 0.001)
 assert_almost_eq(CombatRules.scaled_damage(20.0, -2.0), 0.0, 0.001)
