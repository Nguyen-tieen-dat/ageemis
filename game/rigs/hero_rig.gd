extends "res://rigs/cutout_rig.gd"

# Rig hero — so lieu bo phan/offset sinh tu tools/sprite_parts.py (xem bao cao).
# Goc do la DO, duong = thuan chieu dong ho.

const P_HIPS := "Skeleton2D/Hips"
const P_TORSO := "Skeleton2D/Hips/Torso"
const P_HEAD := "Skeleton2D/Hips/Torso/Head"
const P_ARM_R := "Skeleton2D/Hips/Torso/ArmR"
const P_ARM_L := "Skeleton2D/Hips/Torso/ArmL"
const P_LEG_L := "Skeleton2D/Hips/LegL"
const P_LEG_R := "Skeleton2D/Hips/LegR"

func parts_dir() -> String:
 return "res://sprites/parts"

func bone_tree() -> Dictionary:
 return {
  "Hips": {"parent": "", "offset": Vector2.ZERO},
  "Torso": {"parent": "Hips", "offset": Vector2.ZERO},
  "Head": {"parent": "Torso", "offset": Vector2(0, -55.8)},
  "ArmR": {"parent": "Torso", "offset": Vector2(20.4, -54.4)},
  "ArmL": {"parent": "Torso", "offset": Vector2(-19.8, -53.0)},
  "LegL": {"parent": "Hips", "offset": Vector2(-12, -6)},
  "LegR": {"parent": "Hips", "offset": Vector2(12, -6)},
 }

func rig_parts() -> Dictionary:
 return {
  "leg_l": {"bone": "LegL", "sprite": Vector2(-14, -3.7)},
  "leg_r": {"bone": "LegR", "sprite": Vector2(-16.5, -3.7)},
  "arm_back": {"bone": "ArmL", "sprite": Vector2(-22, -3.7)},
  "torso": {"bone": "Torso", "sprite": Vector2(-30, -68)},
  "head": {"bone": "Head", "sprite": Vector2(-37, -67)},
  "arm_sword": {"bone": "ArmR", "sprite": Vector2(-19, -7.8)},
 }

func draw_order() -> Array:
 return ["leg_l", "leg_r", "arm_back", "torso", "head", "arm_sword"]

func trigger_attack() -> void:
 play_once("attack")

func trigger_hurt() -> void:
 play_once("hurt")

func play_death() -> void:
 play_once("death")

func play_levelup() -> void:
 play_once("levelup")

func animations() -> Dictionary:
 return {
  "idle": anim(1.4, true, {
   P_HIPS + ":position": [[0.0, Vector2.ZERO], [0.7, Vector2(0, -1.5)], [1.4, Vector2.ZERO]],
   P_HEAD + ":rotation": [[0.0, 0.0], [0.7, deg_to_rad(2.0)], [1.4, 0.0]],
   P_ARM_R + ":rotation": [[0.0, deg_to_rad(-2.0)], [0.7, deg_to_rad(2.0)], [1.4, deg_to_rad(-2.0)]],
   P_ARM_L + ":rotation": [[0.0, deg_to_rad(2.0)], [0.7, deg_to_rad(-2.0)], [1.4, deg_to_rad(2.0)]],
  }),
  "walk": anim(0.5, true, {
   P_HIPS + ":position": [[0.0, Vector2.ZERO], [0.125, Vector2(0, -2.5)], [0.25, Vector2.ZERO], [0.375, Vector2(0, -2.5)], [0.5, Vector2.ZERO]],
   P_TORSO + ":rotation": [[0.0, deg_to_rad(4.0)], [0.125, deg_to_rad(1.0)], [0.25, deg_to_rad(-4.0)], [0.375, deg_to_rad(-1.0)], [0.5, deg_to_rad(4.0)]],
   P_HEAD + ":rotation": [[0.0, deg_to_rad(-3.0)], [0.25, deg_to_rad(3.0)], [0.5, deg_to_rad(-3.0)]],
   P_ARM_R + ":rotation": [[0.0, deg_to_rad(16.0)], [0.125, 0.0], [0.25, deg_to_rad(-16.0)], [0.375, 0.0], [0.5, deg_to_rad(16.0)]],
   P_ARM_L + ":rotation": [[0.0, deg_to_rad(-16.0)], [0.125, 0.0], [0.25, deg_to_rad(16.0)], [0.375, 0.0], [0.5, deg_to_rad(-16.0)]],
   P_LEG_L + ":rotation": [[0.0, deg_to_rad(22.0)], [0.125, 0.0], [0.25, deg_to_rad(-22.0)], [0.375, 0.0], [0.5, deg_to_rad(22.0)]],
   P_LEG_R + ":rotation": [[0.0, deg_to_rad(-22.0)], [0.125, 0.0], [0.25, deg_to_rad(22.0)], [0.375, 0.0], [0.5, deg_to_rad(-22.0)]],
  }),
  "attack": anim(0.5, false, {
   P_ARM_R + ":rotation": [[0.0, 0.0], [0.12, deg_to_rad(-38.0)], [0.17, deg_to_rad(-38.0)], [0.24, deg_to_rad(58.0)], [0.33, deg_to_rad(48.0)], [0.5, 0.0]],
   P_TORSO + ":rotation": [[0.0, 0.0], [0.12, deg_to_rad(-9.0)], [0.24, deg_to_rad(11.0)], [0.5, 0.0]],
   P_HEAD + ":rotation": [[0.0, 0.0], [0.12, deg_to_rad(-6.0)], [0.24, deg_to_rad(7.0)], [0.5, 0.0]],
   P_ARM_L + ":rotation": [[0.0, 0.0], [0.12, deg_to_rad(14.0)], [0.24, deg_to_rad(-16.0)], [0.5, 0.0]],
   P_HIPS + ":position": [[0.0, Vector2.ZERO], [0.12, Vector2(0, 1.5)], [0.24, Vector2(0, -1.5)], [0.5, Vector2.ZERO]],
  }),
  "hurt": anim(0.35, false, {
   P_TORSO + ":rotation": [[0.0, 0.0], [0.08, deg_to_rad(-12.0)], [0.35, 0.0]],
   P_HEAD + ":rotation": [[0.0, 0.0], [0.08, deg_to_rad(-10.0)], [0.35, 0.0]],
   P_ARM_R + ":rotation": [[0.0, 0.0], [0.08, deg_to_rad(-22.0)], [0.35, 0.0]],
   P_ARM_L + ":rotation": [[0.0, 0.0], [0.08, deg_to_rad(18.0)], [0.35, 0.0]],
   P_HIPS + ":position": [[0.0, Vector2.ZERO], [0.08, Vector2(0, 2)], [0.35, Vector2.ZERO]],
  }),
  "death": anim(0.7, false, {
   P_HIPS + ":rotation": [[0.0, 0.0], [0.25, deg_to_rad(85.0)], [0.7, deg_to_rad(85.0)]],
   P_HIPS + ":position": [[0.0, Vector2.ZERO], [0.25, Vector2(0, 6)], [0.7, Vector2(0, 10)]],
   P_ARM_R + ":rotation": [[0.0, 0.0], [0.25, deg_to_rad(-40.0)], [0.7, deg_to_rad(-50.0)]],
   P_ARM_L + ":rotation": [[0.0, 0.0], [0.25, deg_to_rad(40.0)], [0.7, deg_to_rad(50.0)]],
   "Skeleton2D:modulate": [[0.0, Color(1, 1, 1, 1)], [0.45, Color(1, 1, 1, 1)], [0.7, Color(1, 1, 1, 0.15)]],
  }),
  "levelup": anim(0.8, false, {
   P_HIPS + ":position": [[0.0, Vector2.ZERO], [0.15, Vector2(0, -22)], [0.35, Vector2.ZERO], [0.5, Vector2(0, -8)], [0.65, Vector2.ZERO]],
   P_ARM_R + ":rotation": [[0.0, 0.0], [0.15, deg_to_rad(-65.0)], [0.65, deg_to_rad(-65.0)], [0.8, 0.0]],
   P_ARM_L + ":rotation": [[0.0, 0.0], [0.15, deg_to_rad(65.0)], [0.65, deg_to_rad(65.0)], [0.8, 0.0]],
   P_HEAD + ":rotation": [[0.0, 0.0], [0.15, deg_to_rad(8.0)], [0.8, 0.0]],
  }),
 }
