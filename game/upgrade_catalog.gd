class_name UpgradeCatalog
extends RefCounted

const CARDS := [
 {"id": "damage", "title": "SAT THUONG +25%", "detail": "TANG SAT THUONG DANH VA SKILL"},
 {"id": "speed", "title": "TOC DO +15%", "detail": "DI CHUYEN NHANH HON"},
 {"id": "heal", "title": "HOI MAU +25", "detail": "HOI 25 HP, KHONG VUOT HP TOI DA"},
 {"id": "max_hp", "title": "MAU TOI DA +20", "detail": "TANG MAU TOI DA VA HOI 20 HP"},
 {"id": "attack_rate", "title": "TAN CONG NHANH +15%", "detail": "GIAM THOI GIAN CHO DANH THUONG"}
]

static func draw_three() -> Array:
 var cards: Array = CARDS.duplicate(true)
 cards.shuffle()
 return cards.slice(0, 3)
