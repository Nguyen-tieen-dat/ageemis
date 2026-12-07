extends Node2D

# Co so cho rig Skeleton2D cutout — dung chung cho hero, quai va nhan vat sau.
# Ke thua bang cach override cac ham: parts_dir, bone_tree, rig_parts,
# draw_order, animations. Sprite gan truc tiep vao Bone2D (Godot 4.7 khong con
# BoneAttachment2D), thu tu ve bang z_index.
# Goc do tinh theo DO, duong = thuan chieu dong ho.

var player: AnimationPlayer
var _moving := false
var _oneshot := ""
var _skeleton: Skeleton2D
var _bones := {}
var _bone_bases := {}

func parts_dir() -> String:
 return ""

func bone_tree() -> Dictionary:
 return {}

func rig_parts() -> Dictionary:
 return {}

func draw_order() -> Array:
 return []

func animations() -> Dictionary:
 return {}

func _ready() -> void:
 var skeleton := Skeleton2D.new()
 skeleton.name = "Skeleton2D"
 _skeleton = skeleton
 var bones := {}
 for bone_name in bone_tree():
  var info: Dictionary = bone_tree()[bone_name]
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
 _bones = bones
 for bone_name in bones:
  _bone_bases[bone_name] = bones[bone_name].position
 for part_name in draw_order():
  var info: Dictionary = rig_parts()[part_name]
  var sprite := Sprite2D.new()
  sprite.name = part_name
  sprite.texture = load(parts_dir() + "/" + part_name + ".png")
  sprite.centered = false
  sprite.offset = info.sprite
  sprite.scale = info.get("scale", Vector2.ONE)
  sprite.z_index = draw_order().find(part_name) + 1
  bones[info.bone].add_child(sprite)
 add_child(skeleton)
 player = AnimationPlayer.new()
 player.name = "AnimationPlayer"
 add_child(player)
 var library := AnimationLibrary.new()
 for anim_name in animations():
  library.add_animation(anim_name, animations()[anim_name])
 player.add_animation_library("", library)
 player.animation_finished.connect(_on_animation_finished)
 _refresh()

func set_moving(moving: bool) -> void:
 if _moving == moving:
  return
 _moving = moving
 _refresh()

func play_once(anim_name: String) -> void:
 if not player.has_animation(anim_name):
  return
 _reset_pose()
 _oneshot = anim_name
 player.play(anim_name)

# Ve lai pose goc truoc khi doi animation — neu khong, cac track chi co o
# animation cu (vi du goc xoay khi chet, modulate mo) se con loi sang animation moi.
func _reset_pose() -> void:
 for bone_name in _bones:
  _bones[bone_name].position = _bone_bases[bone_name]
  _bones[bone_name].rotation = 0.0
  _bones[bone_name].scale = Vector2.ONE
 if _skeleton != null:
  _skeleton.modulate = Color.WHITE

func _refresh() -> void:
 if _oneshot != "":
  return
 var target := "walk" if _moving else "idle"
 if player.current_animation != target or not player.is_playing():
  _reset_pose()
  player.play(target)

func _on_animation_finished(anim_name: StringName) -> void:
 if String(anim_name) == _oneshot:
  _oneshot = ""
  _refresh()

func anim(length: float, loop: bool, tracks: Dictionary) -> Animation:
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
