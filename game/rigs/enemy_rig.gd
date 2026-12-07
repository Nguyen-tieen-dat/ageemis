extends "res://rigs/cutout_rig.gd"

# Rig quai — 6 xuong, sprite giam scale cho tay/duoi (xem tools/sprite_parts.py).
# Goc do la DO, duong = thuan chieu dong ho.

const P_ROOT := "Skeleton2D/Root"
const P_BODY := "Skeleton2D/Root/Body"
const P_ARM_L := "Skeleton2D/Root/Body/ArmL"
const P_ARM_R := "Skeleton2D/Root/Body/ArmR"
const P_TAIL := "Skeleton2D/Root/Body/Tail"
const P_LEG_L := "Skeleton2D/Root/LegL"
const P_LEG_R := "Skeleton2D/Root/LegR"

func parts_dir() -> String:
 return "res://sprites/parts_enemy"

func bone_tree() -> Dictionary:
 return {
  "Root": {"parent": "", "offset": Vector2.ZERO},
  "Body": {"parent": "Root", "offset": Vector2(0, -62.2)},
  "ArmL": {"parent": "Body", "offset": Vector2(-48.9, -35.7)},
  "ArmR": {"parent": "Body", "offset": Vector2(48.9, -35.7)},
  "Tail": {"parent": "Body", "offset": Vector2(33.3, -30.9)},
  "LegL": {"parent": "Root", "offset": Vector2(-22.2, -109)},
  "LegR": {"parent": "Root", "offset": Vector2(22.2, -109)},
 }

func rig_parts() -> Dictionary:
 return {
  "leg_l": {"bone": "LegL", "sprite": Vector2(-53, -5.7)},
  "leg_r": {"bone": "LegR", "sprite": Vector2(-53, -5.7)},
  "tail": {"bone": "Tail", "sprite": Vector2(-10.6, -57.9), "scale": Vector2(0.9, 0.9)},
  "arm_l": {"bone": "ArmL", "sprite": Vector2(-135.8, -43.2), "scale": Vector2(0.85, 0.85)},
  "arm_r": {"bone": "ArmR", "sprite": Vector2(-4.2, -43.2), "scale": Vector2(0.85, 0.85)},
  "body": {"bone": "Body", "sprite": Vector2(-55.5, -113)},
 }

func draw_order() -> Array:
 return ["leg_l", "leg_r", "tail", "arm_l", "arm_r", "body"]

func play_hurt() -> void:
 play_once("hurt")

func play_death() -> void:
 play_once("death")

func play_spawn() -> void:
 play_once("spawn")

func animations() -> Dictionary:
 return {
  "idle": anim(1.2, true, {
   P_BODY + ":rotation": [[0.0, 0.0], [0.6, deg_to_rad(2.0)], [1.2, 0.0]],
   P_TAIL + ":rotation": [[0.0, deg_to_rad(-5.0)], [0.6, deg_to_rad(5.0)], [1.2, deg_to_rad(-5.0)]],
   P_ARM_L + ":rotation": [[0.0, deg_to_rad(-3.0)], [0.6, deg_to_rad(3.0)], [1.2, deg_to_rad(-3.0)]],
   P_ARM_R + ":rotation": [[0.0, deg_to_rad(3.0)], [0.6, deg_to_rad(-3.0)], [1.2, deg_to_rad(3.0)]],
  }),
  "walk": anim(0.5, true, {
   P_ROOT + ":position": [[0.0, Vector2.ZERO], [0.125, Vector2(0, -2.5)], [0.25, Vector2.ZERO], [0.375, Vector2(0, -2.5)], [0.5, Vector2.ZERO]],
   P_BODY + ":rotation": [[0.0, deg_to_rad(2.0)], [0.25, deg_to_rad(-2.0)], [0.5, deg_to_rad(2.0)]],
   P_LEG_L + ":rotation": [[0.0, deg_to_rad(22.0)], [0.125, 0.0], [0.25, deg_to_rad(-22.0)], [0.375, 0.0], [0.5, deg_to_rad(22.0)]],
   P_LEG_R + ":rotation": [[0.0, deg_to_rad(-22.0)], [0.125, 0.0], [0.25, deg_to_rad(22.0)], [0.375, 0.0], [0.5, deg_to_rad(-22.0)]],
   P_ARM_L + ":rotation": [[0.0, deg_to_rad(-18.0)], [0.125, 0.0], [0.25, deg_to_rad(18.0)], [0.375, 0.0], [0.5, deg_to_rad(-18.0)]],
   P_ARM_R + ":rotation": [[0.0, deg_to_rad(18.0)], [0.125, 0.0], [0.25, deg_to_rad(-18.0)], [0.375, 0.0], [0.5, deg_to_rad(18.0)]],
   P_TAIL + ":rotation": [[0.0, deg_to_rad(-10.0)], [0.25, deg_to_rad(10.0)], [0.5, deg_to_rad(-10.0)]],
  }),
  "hurt": anim(0.25, false, {
   P_BODY + ":scale": [[0.0, Vector2.ONE], [0.07, Vector2(1.15, 0.85)], [0.25, Vector2.ONE]],
   P_BODY + ":rotation": [[0.0, 0.0], [0.07, deg_to_rad(-8.0)], [0.25, 0.0]],
  }),
  "death": anim(0.55, false, {
   P_ROOT + ":rotation": [[0.0, 0.0], [0.2, deg_to_rad(75.0)], [0.55, deg_to_rad(90.0)]],
   P_ROOT + ":position": [[0.0, Vector2.ZERO], [0.2, Vector2(0, 4)], [0.55, Vector2(0, 8)]],
   "Skeleton2D:modulate": [[0.0, Color(1, 1, 1, 1)], [0.35, Color(1, 1, 1, 1)], [0.55, Color(1, 1, 1, 0)]],
  }),
  "spawn": anim(0.3, false, {
   P_ROOT + ":scale": [[0.0, Vector2(0.3, 0.3)], [0.2, Vector2(1.15, 1.15)], [0.3, Vector2.ONE]],
  }),
 }
