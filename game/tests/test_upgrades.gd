extends GutTest

func test_three_distinct_cards() -> void:
 var cards := UpgradeCatalog.draw_three()
 assert_eq(cards.size(), 3)
 var ids: Array = []
 for card in cards:
  ids.append(card.id)
 assert_ne(ids[0], ids[1])
 assert_ne(ids[0], ids[2])
 assert_ne(ids[1], ids[2])

func test_catalog_has_five_cards() -> void:
 assert_eq(UpgradeCatalog.CARDS.size(), 5)
