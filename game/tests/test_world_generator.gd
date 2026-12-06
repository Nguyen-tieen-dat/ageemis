extends GutTest

func test_chunk_edges_and_negative_coordinates() -> void:
 assert_eq(WorldGenerator.chunk_for_tile(0, 0), Vector2i(0, 0))
 assert_eq(WorldGenerator.chunk_for_tile(7, 7), Vector2i(0, 0))
 assert_eq(WorldGenerator.chunk_for_tile(8, 8), Vector2i(1, 1))
 assert_eq(WorldGenerator.chunk_for_tile(-1, -1), Vector2i(-1, -1))
 assert_eq(WorldGenerator.chunk_for_tile(-8, -8), Vector2i(-1, -1))
 assert_eq(WorldGenerator.chunk_for_tile(-9, -9), Vector2i(-2, -2))

func test_generation_is_deterministic() -> void:
 assert_eq(WorldGenerator.variation(-20, 15), WorldGenerator.variation(-20, 15))
 assert_true(WorldGenerator.is_street(-8, 2))
 assert_false(WorldGenerator.is_street(-7, 2))
