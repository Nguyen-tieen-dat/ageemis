extends GutTest

const SCENES := [
 "res://ui/main_menu.tscn",
 "res://ui/select_screen.tscn",
 "res://ui/settings_screen.tscn",
 "res://ui/results.tscn",
 "res://rigs/hero_rig.tscn",
 "res://rigs/enemy_rig.tscn",
 "res://main.tscn",
]

func test_scenes_instantiate() -> void:
 for path in SCENES:
  var scene: PackedScene = load(path)
  assert_not_null(scene, path)
  var node := scene.instantiate()
  assert_not_null(node, path)
  add_child_autoqfree(node)

func test_sprites_load() -> void:
 for path in ["res://sprites/hero.png", "res://sprites/enemy.png"]:
  var texture: Texture2D = load(path)
  assert_not_null(texture, path)
  assert_eq(texture.get_size(), Vector2(256, 256), path)

func test_main_menu_buttons_have_unique_ids() -> void:
 var menu = load("res://ui/main_menu.tscn").instantiate()
 add_child_autoqfree(menu)
 var ids: Array = []
 var seen := {}
 for button in menu._buttons():
  ids.append(button.id)
  seen[button.id] = true
 assert_eq(ids.size(), 3)
 assert_eq(seen.size(), ids.size())
 assert_true("play" in ids)
