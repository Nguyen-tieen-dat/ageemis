extends Node2D

# Rig Skeleton2D cutout cho hero — khung xương dùng chung cho các nhân vật sau.
# Xương: Hips -> Torso -> Head/ArmR/ArmL; Hips -> LegL/LegR.
# Bo phan sprite (sprites/parts/) gan truc tiep lam con cua Bone2D (Godot 4.7
# khong con BoneAttachment2D); thu tu ve dat bang z_index.
# Animation idle/walk/attack duoc tao bang code de chay duoc ngay va de test;
# chinh sua so lieu o day (goc do la DO, duong = thuan chieu dong ho).
const PARTS_DIR := "res://sprites/parts"

const P_HIPS := "Skeleton2D/Hips"
const P_TORSO := "Skeleton2D/Hips/Torso"
const P_HEAD := "Skeleton2D/Hips/Torso/Head"
const P_ARM_R := "Skeleton2D/Hips/Torso/ArmR"
const P_ARM_L := "Skeleton2D/Hips/Torso/ArmL"
const P_LEG_L := "Skeleton2D/Hips/LegL"
const P_LEG_R := "Skeleton2D/Hips/LegR"

# name: {bone, offset (xuong con so voi xuong me), sprite (goc tren trai so voi pivot xuong)}
const RIG := {
 "head": {"bone": "Head", "sprite": Vector2(-38.25, -78.5)},
 "torso": {"bone": "Torso", "sprite": Vector2(-38.0, -78.0)},
 "arm_back": {"bone": "ArmL", "sprite": Vector2(-12.0, -7.5)},
 "arm_sword": {"bone": "ArmR", "sprite": Vector2(0.25, -10.5)},
 "leg_l": {"bone": "LegL", "sprite": Vector2(-13.5, -5.5)},
 "leg_r": {"bone": "LegR", "sprite": Vector2(-22.5, -5.5)},
}
const DRAW_ORDER := ["leg_l", "leg_r", "arm_back", "torso", "head", "arm_sword"]
const BONE_TREE := {
 "Hips": {"parent": "", "offset": Vector2.ZERO},
 "Torso": {"parent": "Hips", "offset": Vector2.ZERO},
 "Head": {"parent": "Torso", "offset": Vector2(-1.75, -70.0)},
 "ArmR": {"parent": "Torso", "offset": Vector2(20.5, -65.0)},
 "ArmL": {"parent": "Torso", "offset": Vector2(-26.0, -66.75)},
 "LegL": {"parent": "Hips", "offset": Vector2(-25.0, 3.75)},
 "LegR": {"parent": "Hips", "offset": Vector2(13.25, 3.75)},
}

var player: AnimationPlayer
var _moving := false
var _attacking := false

func _ready() -> void:
 var skeleton := Skeleton2D.new()
 skeleton.name = "Skeleton2D"
 var bones := {}
 for bone_name in BONE_TREE:
  var info: Dictionary = BONE_TREE[bone_name]
  var bone := Bone2D.new()
  bone.name = bone_name
  bone.position = info.offset
  bone.rest = Transform2D(0.0, info.offset)
  bone.set("auto_calculate_length_and_angle", false)
  bone.length = 8.0
  if String(info.parent) == "":
   skeleton.add_child(bone)
  else:
   bones[info.parent].add_child(bone)
  bones[bone_name] = bone
 for part_name in DRAW_ORDER:
  var info: Dictionary = RIG[part_name]
  var sprite := Sprite2D.new()
  sprite.name = part_name
  sprite.texture = load(PARTS_DIR + "/" + part_name + ".png")
  sprite.centered = false
  sprite.offset = info.sprite
  sprite.z_index = DRAW_ORDER.find(part_name) + 1
  bones[info.bone].add_child(sprite)
 add_child(skeleton)
 player = AnimationPlayer.new()
 player.name = "AnimationPlayer"
 add_child(player)
 var library := AnimationLibrary.new()
 library.add_animation("idle", _build_idle())
 library.add_animation("walk", _build_walk())
 library.add_animation("attack", _build_attack())
 player.add_animation_library("", library)
 player.animation_finished.connect(_on_animation_finished)
 _refresh()

func set_moving(moving: bool) -> void:
 _moving = moving
 _refresh()

func trigger_attack() -> void:
 _attacking = true
 player.play("attack")

func _refresh() -> void:
 if _attacking:
  return
 player.play("walk" if _moving else "idle")

func _on_animation_finished(anim_name: StringName) -> void:
 if anim_name == "attack":
  _attacking = false
  _refresh()

func _anim(length: float, loop: bool, tracks: Dictionary) -> Animation:
 var animation := Animation.new()
 animation.length = length
 if loop:
  animation.loop_mode = Animation.LOOP_LINEAR
 for path in tracks:
  var track := animation.add_track(Animation.TYPE_VALUE)
  animation.track_set_path(track, NodePath(path))
  for key: Array in tracks[path]:
   animation.track_insert_key(track, key[0], key[1])
 return animation

func _build_idle() -> Animation:
 return _anim(1.4, true, {
  P_HIPS + ":position": [[0.0, Vector2.ZERO], [0.7, Vector2(0, -1.5)], [1.4, Vector2.ZERO]],
  P_HEAD + ":rotation": [[0.0, 0.0], [0.7, deg_to_rad(2.0)], [1.4, 0.0]],
  P_ARM_R + ":rotation": [[0.0, deg_to_rad(-2.0)], [0.7, deg_to_rad(2.0)], [1.4, deg_to_rad(-2.0)]],
  P_ARM_L + ":rotation": [[0.0, deg_to_rad(2.0)], [0.7, deg_to_rad(-2.0)], [1.4, deg_to_rad(2.0)]],
 })

func _build_walk() -> Animation:
 return _anim(0.5, true, {
  P_HIPS + ":position": [[0.0, Vector2.ZERO], [0.125, Vector2(0, -2.0)], [0.25, Vector2.ZERO], [0.375, Vector2(0, -2.0)], [0.5, Vector2.ZERO]],
  P_TORSO + ":rotation": [[0.0, deg_to_rad(3.0)], [0.25, deg_to_rad(-3.0)], [0.5, deg_to_rad(3.0)]],
  P_HEAD + ":rotation": [[0.0, deg_to_rad(-2.0)], [0.25, deg_to_rad(2.0)], [0.5, deg_to_rad(-2.0)]],
  P_ARM_R + ":rotation": [[0.0, deg_to_rad(12.0)], [0.25, deg_to_rad(-12.0)], [0.5, deg_to_rad(12.0)]],
  P_ARM_L + ":rotation": [[0.0, deg_to_rad(-12.0)], [0.25, deg_to_rad(12.0)], [0.5, deg_to_rad(-12.0)]],
  P_LEG_L + ":rotation": [[0.0, deg_to_rad(18.0)], [0.25, deg_to_rad(-18.0)], [0.5, deg_to_rad(18.0)]],
  P_LEG_R + ":rotation": [[0.0, deg_to_rad(-18.0)], [0.25, deg_to_rad(18.0)], [0.5, deg_to_rad(-18.0)]],
 })

func _build_attack() -> Animation:
 return _anim(0.45, false, {
  P_ARM_R + ":rotation": [[0.0, 0.0], [0.1, deg_to_rad(-25.0)], [0.18, deg_to_rad(50.0)], [0.28, deg_to_rad(45.0)], [0.45, 0.0]],
  P_TORSO + ":rotation": [[0.0, 0.0], [0.1, deg_to_rad(-5.0)], [0.18, deg_to_rad(6.0)], [0.45, 0.0]],
  P_HEAD + ":rotation": [[0.0, 0.0], [0.18, deg_to_rad(-4.0)], [0.45, 0.0]],
  P_ARM_L + ":rotation": [[0.0, 0.0], [0.18, deg_to_rad(-8.0)], [0.45, 0.0]],
 })
