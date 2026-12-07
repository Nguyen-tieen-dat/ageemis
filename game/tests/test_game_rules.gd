extends GutTest

func test_mode_goals_are_approved_milestones() -> void:
 assert_eq(GameRules.goal_value("survival", 0), 300.0)
 assert_eq(GameRules.goal_value("survival", 2), 900.0)
 assert_eq(GameRules.goal_value("survival", 3), 1800.0)
 assert_eq(GameRules.goal_value("kill", 0), 300.0)
 assert_eq(GameRules.goal_value("kill", 2), 1000.0)
 assert_eq(GameRules.goal_value("protect", 1), 600.0)
 assert_eq(GameRules.goal_value("protect", 3), 1800.0)
 assert_eq(GameRules.PROTECT_TARGET_HP, 1000.0)

func test_tier_clamping() -> void:
 assert_eq(GameRules.valid_tier("kill", 99), 2)
 assert_eq(GameRules.valid_tier("protect", -3), 0)
 assert_eq(GameRules.valid_tier("protect", 99), 3)
 assert_eq(GameRules.tiers_for("protect").size(), 4)
 assert_eq(GameRules.tiers_for("kill").size(), 3)

func test_survival_win_by_time() -> void:
 assert_eq(GameRules.evaluate("survival", 0, 299.9, 0, true, true), GameRules.MatchState.PLAYING)
 assert_eq(GameRules.evaluate("survival", 0, 300.0, 0, true, true), GameRules.MatchState.WIN)

func test_kill_win_by_kills() -> void:
 assert_eq(GameRules.evaluate("kill", 1, 0.0, 599, true, true), GameRules.MatchState.PLAYING)
 assert_eq(GameRules.evaluate("kill", 1, 0.0, 600, true, true), GameRules.MatchState.WIN)

func test_protect_test_rules() -> void:
 assert_eq(GameRules.evaluate("protect", 0, 10.0, 10, true, true), GameRules.MatchState.PLAYING)
 assert_eq(GameRules.evaluate("protect", 0, 300.0, 10, true, true), GameRules.MatchState.WIN)
 assert_eq(GameRules.evaluate("protect", 0, 10.0, 10, true, false), GameRules.MatchState.LOSE)

func test_player_death_loses_every_mode() -> void:
 for mode in GameRules.MODES:
  assert_eq(GameRules.evaluate(mode, 0, 99999.0, 9999, false, true), GameRules.MatchState.LOSE, mode)

func test_objective_text() -> void:
 assert_eq(GameRules.objective_text("kill", 0), "DIET QUAI 300")
 assert_eq(GameRules.objective_text("survival", 0), "SINH TON 05:00")
 assert_eq(GameRules.clock_text(610.0), "10:10")
