extends GutTest

func _make_config():
 return load("res://run_config.gd").new()

func test_defaults() -> void:
 var config = _make_config()
 assert_eq(config.weapon_id, "K01-V01")
 assert_eq(config.mode_id, "survival")
 assert_eq(config.mode_tier, 0)
 assert_eq(config.current_weapon().get("id"), "K01-V01")
 config.free()

func test_weapon_list_has_176() -> void:
 var config = _make_config()
 assert_eq(config.weapon_list().size(), 176)
 config.free()

func test_select_weapon_validates() -> void:
 var config = _make_config()
 assert_true(config.select_weapon("K02-V05"))
 assert_eq(config.weapon_id, "K02-V05")
 assert_false(config.select_weapon("KHONG-TON-TAI"))
 assert_eq(config.weapon_id, "K02-V05")
 config.free()

func test_mode_and_tier_clamped() -> void:
 var config = _make_config()
 config.set_mode("kill")
 config.set_mode_tier(99)
 assert_eq(config.mode_id, "kill")
 assert_eq(config.mode_tier, 2)
 config.set_mode("protect")
 config.set_mode_tier(99)
 assert_eq(config.mode_tier, 3)
 config.set_mode("kill")
 assert_eq(config.mode_tier, 2)
 config.free()

func test_record_result() -> void:
 var config = _make_config()
 config.record_result(true, 12, 34.0, 5)
 assert_true(config.last_result.get("win"))
 assert_eq(config.last_result.get("kills"), 12)
 assert_eq(config.last_result.get("level"), 5)
 config.free()

func test_settings_round_trip() -> void:
 var path := "user://test_settings.cfg"
 var config = _make_config()
 config.settings["sfx_volume"] = 30
 config.settings["vibration"] = false
 config.settings["target_fps"] = 30
 config.save_settings(path)
 var other = _make_config()
 other.settings = config.settings.duplicate(true)
 other.settings["sfx_volume"] = 80
 other.settings["vibration"] = true
 other.settings["target_fps"] = 60
 other.load_settings(path)
 assert_eq(other.settings["sfx_volume"], 30)
 assert_false(other.settings["vibration"])
 assert_eq(other.settings["target_fps"], 30)
 config.free()
 other.free()
