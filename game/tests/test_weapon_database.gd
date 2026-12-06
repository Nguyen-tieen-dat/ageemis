extends GutTest

func test_approved_weapon_data() -> void:
 var weapons := WeaponDatabase.load_all()
 assert_eq(weapons.size(), 176)
 var starter := WeaponDatabase.find_by_id(weapons, "K01-V01")
 assert_false(starter.is_empty())
 assert_eq(starter.get("rarity_display"), "F+")
 assert_false(starter.get("block_available"))
 assert_almost_eq(float(starter.get("damage", 0.0)), 20.4, 0.001)
 assert_almost_eq(float(starter.get("attacks_per_second", 0.0)), 1.42, 0.001)
