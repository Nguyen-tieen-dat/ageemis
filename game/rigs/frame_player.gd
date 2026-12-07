extends Node2D

# Phat sprite sheet theo motion.json (dinh dang dotomata): mot hang moi action,
# moi o mot frame. Goc node = diem foot trong o — dat node tai chan nhan vat.
# Frame chuyen nguyen pixel (sheet da luot san); lat bang flip_h; chop mask
# khi trung don; bob khi di chuyen va pop scale khi sinh/an mung — deu la
# bien doi nguyen pixel.
signal finished(action: String)

const DEFAULT_FRAME_MS := 70.0

var motion := {}
var frames := {}
var flip := false
var base_scale := Vector2.ONE
var bob_enabled := false
var _sprite: Sprite2D
var _mask: Texture2D
var _action := ""
var _index := 0
var _timer := 0.0
var _oneshot := ""
var _flash := 0.0
var _bob_time := 0.0
var _pop := 0.0
var _frame_ms := {}

func load_motion(path: String) -> void:
 motion = JSON.parse_string(FileAccess.get_file_as_string(path + "_motion.json"))
 var sheet: Texture2D = load(path + "_sheet.png")
 _mask = load(path + "_mask.png")
 var cw := int(motion.cell.width)
 var ch := int(motion.cell.height)
 for action in motion.actions:
  var list: Array = []
  for f in action.frames:
   var at := AtlasTexture.new()
   at.atlas = sheet
   at.region = Rect2(int(f.x), int(f.y), cw, ch)
   list.append(at)
  frames[action.name] = list
  _frame_ms[action.name] = float(action.frame_ms)
 _sprite = Sprite2D.new()
 _sprite.centered = false
 _sprite.texture_filter = TEXTURE_FILTER_NEAREST
 _sprite.offset = -Vector2(float(motion.foot.x), float(motion.foot.y))
 add_child(_sprite)
 if frames.has("idle"):
  _action = "idle"
  _apply()

func play_loop(action: String) -> void:
 if _oneshot != "" or not frames.has(action) or _action == action:
  return
 _action = action
 _index = 0
 _timer = 0.0
 _apply()

func play_once(action: String) -> void:
 if not frames.has(action):
  return
 _oneshot = action
 _action = action
 _index = 0
 _timer = 0.0
 _apply()

func trigger_attack() -> void:
 play_once("attack")

func trigger_hurt() -> void:
 _flash = 0.12
 play_once("hit")

func play_hurt() -> void:
 trigger_hurt()

func play_death() -> void:
 play_once("down")

func play_spawn() -> void:
 _pop = 0.25

func play_levelup() -> void:
 _pop = 0.35

func set_moving(moving: bool) -> void:
 bob_enabled = moving

func _apply() -> void:
 var list: Array = frames.get(_action, [])
 if not list.is_empty():
  _sprite.texture = list[clampi(_index, 0, list.size() - 1)]
  _sprite.flip_h = flip

func _process(delta: float) -> void:
 _flash = maxf(0.0, _flash - delta)
 var pop_now := _pop
 _pop = maxf(0.0, _pop - delta)
 if bob_enabled:
  _bob_time += delta
 else:
  _bob_time = 0.0
 var bob := -1.0 if int(_bob_time * 7.0) % 2 == 1 else 0.0
 _sprite.offset.y = -float(motion.foot.y) + bob
 var s := 1.0 + pop_now * 0.6
 scale = base_scale * s
 if _flash > 0.0:
  _sprite.modulate = Color(2.6, 2.6, 2.6, 1.0)
 else:
  _sprite.modulate = Color.WHITE
 if _action == "" or _frame_ms.is_empty():
  return
 _timer += delta
 var step: float = float(_frame_ms.get(_action, DEFAULT_FRAME_MS)) / 1000.0
 while _timer >= step:
  _timer -= step
  var list: Array = frames[_action]
  _index += 1
  if _index >= list.size():
   if _oneshot != "":
    var done := _oneshot
    _oneshot = ""
    _action = "idle" if frames.has("idle") else _action
    _index = 0
    finished.emit(done)
   else:
    _index = 0
  _apply()
