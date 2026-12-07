class_name UpgradeCatalog
extends RefCounted

const CARDS := [
 {"id": "damage", "title": "SÁT THƯƠNG +25%", "detail": "Tăng sát thương đòn đánh và kỹ năng"},
 {"id": "speed", "title": "TỐC ĐỘ +15%", "detail": "Di chuyển nhanh hơn"},
 {"id": "heal", "title": "HỒI MÁU +25", "detail": "Hồi 25 HP, không vượt HP tối đa"},
 {"id": "max_hp", "title": "MÁU TỐI ĐA +20", "detail": "Tăng máu tối đa và hồi 20 HP"},
 {"id": "attack_rate", "title": "ĐÁNH NHANH +15%", "detail": "Giảm thời gian chờ đòn đánh"},
]

static func draw_three() -> Array:
 var cards: Array = CARDS.duplicate(true)
 cards.shuffle()
 return cards.slice(0, 3)
