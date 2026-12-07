class_name GameRules
extends RefCounted

# Luat cho cac che do. Moc tieu da duoc duyet 07/12/2026:
# - Sinh ton/BAO VE: 5/10/15/30 phut; Diet quai: 300/600/1000 quai.
# - Luat bao ve (ban thu da duyet): muc tieu 1000 HP, quai tan cong muc
#   tieu va van danh nguoi choi khi cham; muc tieu het HP thi thua.
enum MatchState { PLAYING, WIN, LOSE }

const MODES := ["survival", "kill", "protect"]
const MODE_TITLES := {
 "survival": "SINH TON",
 "kill": "DIET QUAI",
 "protect": "BAO VE MUC TIEU",
}
const MODE_DESCRIPTIONS := {
 "survival": "SONG DEN MOC THOI GIAN DE THANG",
 "kill": "HA DU SO QUAI DE THANG",
 "protect": "BAO VE MUC TIEU DEN MOC THOI GIAN",
}
const SURVIVAL_TIERS := [300.0, 600.0, 900.0, 1800.0]
const KILL_TIERS := [300.0, 600.0, 1000.0]
const PROTECT_TIERS := [300.0, 600.0, 900.0, 1800.0]
const PROTECT_TARGET_HP := 1000.0

static func tiers_for(mode: String) -> Array:
 if mode == "kill":
  return KILL_TIERS
 if mode == "protect":
  return PROTECT_TIERS
 return SURVIVAL_TIERS

static func valid_tier(mode: String, tier: int) -> int:
 return clampi(tier, 0, tiers_for(mode).size() - 1)

static func goal_value(mode: String, tier: int) -> float:
 return tiers_for(mode)[valid_tier(mode, tier)]

static func is_kill_goal(mode: String) -> bool:
 return mode == "kill"

static func evaluate(mode: String, tier: int, time_sec: float, kills: int, player_alive: bool, target_alive: bool) -> int:
 if not player_alive:
  return MatchState.LOSE
 if mode == "protect" and not target_alive:
  return MatchState.LOSE
 var goal := goal_value(mode, tier)
 if is_kill_goal(mode):
  if kills >= int(goal):
   return MatchState.WIN
 elif time_sec >= goal:
  return MatchState.WIN
 return MatchState.PLAYING

static func objective_text(mode: String, tier: int) -> String:
 var goal := goal_value(mode, tier)
 if is_kill_goal(mode):
  return "%s %d" % [MODE_TITLES[mode], int(goal)]
 return "%s %s" % [MODE_TITLES[mode], clock_text(goal)]

static func clock_text(seconds: float) -> String:
 var total := maxi(0, int(seconds))
 return "%02d:%02d" % [floori(total / 60.0), total % 60]
