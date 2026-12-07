extends Node

# Du lieu chon truoc tran va cai dat nguoi choi. Autoload ten RunConfig.
# Cac o chua mo (nhan vat/skin/map khac) khong duoc tu dien noi dung —
# chi luu nhung gi da co trong du lieu hoac da duoc thong nhat.
const SETTINGS_PATH := "user://ageemis_settings.cfg"
const DEFAULT_WEAPON := "K01-V01"
const DEFAULT_MODE := "survival"

var character_id := "hero0"
var weapon_id := DEFAULT_WEAPON
var map_id := "city"
var mode_id := DEFAULT_MODE
var mode_tier := 0
var last_result := {}
var settings := {
 "sfx_volume": 80,
 "ui_volume": 80,
 "music_volume": 70,
 "vibration": true,
 "target_fps": 60,
}
var _weapons_cache := []
var _music: AudioStreamPlayer

func _ready() -> void:
 load_settings()
 apply_settings()
 _music = AudioStreamPlayer.new()
 _music.bus = "Music"
 add_child(_music)
 play_music("menu")

func play_music(track: String) -> void:
 if _music == null:
  return
 if _music.playing and _music.get_meta("track", "") == track:
  return
 var stream: AudioStream = load("res://audio/music_%s.ogg" % track)
 if stream == null:
  return
 stream.loop = true
 _music.stream = stream
 _music.set_meta("track", track)
 _music.play()

func weapon_list() -> Array:
 if _weapons_cache.is_empty():
  _weapons_cache = WeaponDatabase.load_all()
 return _weapons_cache

func current_weapon() -> Dictionary:
 var weapon := WeaponDatabase.find_by_id(weapon_list(), weapon_id)
 if weapon.is_empty():
  return WeaponDatabase.find_by_id(weapon_list(), DEFAULT_WEAPON)
 return weapon

func select_weapon(weapon: String) -> bool:
 if WeaponDatabase.find_by_id(weapon_list(), weapon).is_empty():
  return false
 weapon_id = weapon
 return true

func set_mode(value: String) -> void:
 if value in GameRules.MODES:
  mode_id = value
  mode_tier = GameRules.valid_tier(mode_id, mode_tier)

func set_mode_tier(value: int) -> void:
 mode_tier = GameRules.valid_tier(mode_id, value)

func goal_value() -> float:
 return GameRules.goal_value(mode_id, mode_tier)

func record_result(win: bool, kills: int, time_sec: float, level: int) -> void:
 last_result = {
  "win": win,
  "kills": kills,
  "time_sec": time_sec,
  "level": level,
  "mode_id": mode_id,
  "mode_tier": mode_tier,
 }

func vibration_enabled() -> bool:
 return bool(settings.get("vibration", true))

func apply_settings() -> void:
 Engine.max_fps = int(settings.get("target_fps", 60))
 _set_bus_volume("SFX", int(settings.get("sfx_volume", 80)))
 _set_bus_volume("UI", int(settings.get("ui_volume", 80)))
 _set_bus_volume("Music", int(settings.get("music_volume", 70)))

func _set_bus_volume(bus_name: String, value: int) -> void:
 var index := AudioServer.get_bus_index(bus_name)
 if index < 0:
  return
 var volume := clampi(value, 0, 100)
 AudioServer.set_bus_mute(index, volume <= 0)
 AudioServer.set_bus_volume_db(index, linear_to_db(maxf(0.01, volume / 100.0)))

func save_settings(path: String = SETTINGS_PATH) -> void:
 var config := ConfigFile.new()
 for key in settings:
  config.set_value("settings", key, settings[key])
 var error := config.save(path)
 if error != OK:
  push_error("Khong luu duoc cai dat: " + path)

func load_settings(path: String = SETTINGS_PATH) -> void:
 var config := ConfigFile.new()
 if config.load(path) != OK:
  return
 for key in settings:
  if config.has_section_key("settings", key):
   settings[key] = config.get_value("settings", key)
