class_name WeaponDatabase
extends RefCounted

const PATH := "res://data/weapons.json"

static func load_all() -> Array:
 if not FileAccess.file_exists(PATH):
  push_error("Weapon data missing: " + PATH)
  return []
 var data = JSON.parse_string(FileAccess.get_file_as_string(PATH))
 if data is Array:
  return data
 push_error("Invalid weapon data")
 return []

static func find_by_id(weapons: Array, weapon_id: String) -> Dictionary:
 for weapon in weapons:
  if weapon is Dictionary and weapon.get("id", "") == weapon_id:
   return weapon
 return {}
