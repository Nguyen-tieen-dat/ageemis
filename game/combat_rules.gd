class_name CombatRules
extends RefCounted

static func xp_needed(level: int) -> int:
 return 5 + maxi(level - 1, 0) * 3

static func valid_target(player: Vector2, enemy: Vector2, max_range: float) -> bool:
 return player.distance_squared_to(enemy) <= max_range * max_range

static func scaled_damage(base: float, bonus: float) -> float:
 return maxf(0.0, base * (1.0 + bonus))
