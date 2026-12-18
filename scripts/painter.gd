extends RefCounted

static var _tilt: float = 0.0
static var hold_gear: bool = false
static var _gear_on: bool = false
static var _gear_at: Vector2 = Vector2.ZERO
static var _gear_ang: float = 0.0
static var _gear_scale: float = 1.0
static var saber_navy: bool = false
static var sheet_on: Dictionary = {}
static var school_on: Dictionary = {}
static var night_on: Dictionary = {}
static var hero_dress: String = ""
static var paints: int = 0
const SWORD_FIRE: Texture2D = preload("res://art/weapons/sword_fire.png")
const SWORD_ICE: Texture2D = preload("res://art/weapons/sword_ice.png")
const SWORD_LIGHTNING: Texture2D = preload("res://art/weapons/sword_lightning.png")
const SWORD_DARK: Texture2D = preload("res://art/weapons/sword_dark.png")
const WAND_FIRE: Texture2D = preload("res://art/weapons/wand_fire.png")
const WAND_ICE: Texture2D = preload("res://art/weapons/wand_ice.png")
const WAND_LIGHTNING: Texture2D = preload("res://art/weapons/wand_lightning.png")
const WAND_DARK: Texture2D = preload("res://art/weapons/wand_dark.png")
const BOW_FIRE: Texture2D = preload("res://art/weapons/bow_fire.png")
const BOW_ICE: Texture2D = preload("res://art/weapons/bow_ice.png")
const BOW_LIGHTNING: Texture2D = preload("res://art/weapons/bow_lightning.png")
const BOW_DARK: Texture2D = preload("res://art/weapons/bow_dark.png")
const ICE_CAST_0: Texture2D = preload("res://art/skills/ice_cast_0.png")
const ICE_CAST_1: Texture2D = preload("res://art/skills/ice_cast_1.png")
const ICE_CAST_2: Texture2D = preload("res://art/skills/ice_cast_2.png")
const ICE_CAST_3: Texture2D = preload("res://art/skills/ice_cast_3.png")
const ICE_SLASH_0: Texture2D = preload("res://art/skills/ice_slash_0.png")
const ICE_SLASH_1: Texture2D = preload("res://art/skills/ice_slash_1.png")
const ICE_SLASH_2: Texture2D = preload("res://art/skills/ice_slash_2.png")
const FIRE_DASH_CAST: Array[Texture2D] = [
	preload("res://art/skills/fire_dash_cast_0.png"),
	preload("res://art/skills/fire_dash_cast_1.png"),
	preload("res://art/skills/fire_dash_cast_2.png"),
	preload("res://art/skills/fire_dash_cast_3.png"),
]
const FIRE_DASH: Array[Texture2D] = [
	preload("res://art/skills/fire_dash_0.png"),
	preload("res://art/skills/fire_dash_1.png"),
	preload("res://art/skills/fire_dash_2.png"),
	preload("res://art/skills/fire_dash_3.png"),
]
const FIRE_DASH_PATH: Array[Texture2D] = [
	preload("res://art/skills/fire_dash_path_0.png"),
	preload("res://art/skills/fire_dash_path_1.png"),
	preload("res://art/skills/fire_dash_path_2.png"),
	preload("res://art/skills/fire_dash_path_3.png"),
]
const SLASH_FIRE: Texture2D = preload("res://art/weapons/slash_fire.png")
const SLASH_ICE: Texture2D = preload("res://art/weapons/slash_ice.png")
const SLASH_LIGHTNING: Texture2D = preload("res://art/weapons/slash_lightning.png")
const SLASH_DARK: Texture2D = preload("res://art/weapons/slash_dark.png")
const COW_FIT := 0.82
const PEOPLE := {
	"shield": preload("res://art/people/shield.png"),
	"saber": preload("res://art/people/saber.png"),
	"archer": preload("res://art/people/archer.png"),
	"knives": preload("res://art/people/knives.png"),
	"firebow": preload("res://art/people/firebow.png"),
	"fan": preload("res://art/people/fan.png"),
	"ward": preload("res://art/people/ward.png"),
	"javelin": preload("res://art/people/javelin.png"),
	"drum": preload("res://art/people/drum.png"),
	"smog": preload("res://art/people/smog.png"),
	"buck": preload("res://art/people/buck.png"),
	"scope": preload("res://art/people/scope.png"),
	"bomber": preload("res://art/people/bomber.png"),
	"aria": preload("res://art/people/aria.png"),
	"cow": preload("res://art/people/cow.png"),
	"crow": preload("res://art/people/crow.png"),
	"walker": preload("res://art/people/walker.png"),
	"runner": preload("res://art/people/runner.png"),
	"howler": preload("res://art/people/howler.png"),
	"viper": preload("res://art/people/viper.png"),
	"herald": preload("res://art/people/herald.png"),
	"storm": preload("res://art/people/storm.png"),
	"shell": preload("res://art/people/shell.png"),
	"oni": preload("res://art/people/oni.png"),
	"moth": preload("res://art/people/moth.png"),
	"elder": preload("res://art/people/elder.png"),
	"glut": preload("res://art/people/glut.png"),
	"brood": preload("res://art/people/brood.png"),
	"ling": preload("res://art/people/ling.png"),
	"boss": preload("res://art/people/boss.png"),
	"lancer": preload("res://art/people/lancer.png"),
	"berserker": preload("res://art/people/berserker.png"),
	"horse": preload("res://art/people/horse.png"),
	"suicide": preload("res://art/people/suicide.png"),
	"assassin": preload("res://art/people/assassin.png"),
	"heal": preload("res://art/people/heal.png"),
	"level": preload("res://art/people/level.png"),
}


# Walk on the top row, the strike on the bottom row. Every frame is the
# same body height and faces right. The enemy side mirrors the sprite.
const PEOPLE_ANIM := {
	"shield": preload("res://art/people/anim/shield.png"),
	"saber": preload("res://art/people/anim/saber.png"),
	"archer": preload("res://art/people/anim/archer.png"),
	"knives": preload("res://art/people/anim/knives.png"),
	"firebow": preload("res://art/people/anim/firebow.png"),
	"fan": preload("res://art/people/anim/fan.png"),
	"ward": preload("res://art/people/anim/ward.png"),
	"javelin": preload("res://art/people/anim/javelin.png"),
	"drum": preload("res://art/people/anim/drum.png"),
	"smog": preload("res://art/people/anim/smog.png"),
	"buck": preload("res://art/people/anim/buck.png"),
	"scope": preload("res://art/people/anim/scope.png"),
	"bomber": preload("res://art/people/anim/bomber.png"),
	"aria": preload("res://art/people/anim/aria.png"),
	"cow": preload("res://art/people/anim/cow.png"),
	"crow": preload("res://art/people/anim/crow.png"),
	"walker": preload("res://art/people/anim/walker.png"),
	"runner": preload("res://art/people/anim/runner.png"),
	"howler": preload("res://art/people/anim/howler.png"),
	"viper": preload("res://art/people/anim/viper.png"),
	"herald": preload("res://art/people/anim/herald.png"),
	"storm": preload("res://art/people/anim/storm.png"),
	"shell": preload("res://art/people/anim/shell.png"),
	"oni": preload("res://art/people/anim/oni.png"),
	"moth": preload("res://art/people/anim/moth.png"),
	"elder": preload("res://art/people/anim/elder.png"),
	"glut": preload("res://art/people/anim/glut.png"),
	"brood": preload("res://art/people/anim/brood.png"),
	"ling": preload("res://art/people/anim/ling.png"),
	"boss": preload("res://art/people/anim/boss.png"),
	"lancer": preload("res://art/people/anim/lancer.png"),
	"berserker": preload("res://art/people/anim/berserker.png"),
	"horse": preload("res://art/people/anim/horse.png"),
	"suicide": preload("res://art/people/anim/suicide.png"),
	"assassin": preload("res://art/people/anim/assassin.png"),
	"heal": preload("res://art/people/anim/heal.png"),
	"level": preload("res://art/people/anim/level.png"),
}


static func as_monster(look: Dictionary) -> Dictionary:
	var row := look.duplicate()
	row["skin"] = Color("8d9a7a")
	row["cloth"] = Color("141816")
	row["trim"] = Color("5d7a48")
	row["faction"] = "cursed"
	row["horns"] = true
	row["sash"] = false
	return row


static func as_human(look: Dictionary) -> Dictionary:
	var row := look.duplicate()
	row["skin"] = Color("cbb8a6")
	row["cloth"] = Color("241418")
	row["trim"] = Color("8e2430")
	row["faction"] = "clan"
	row["sash"] = true
	row["horns"] = false
	return row


static func wears_own(kind: String) -> bool:
	return kind == "sword" or kind == "archer" or kind == "shield" or kind == "saber" or kind == "lancer" or kind == "berserker" or kind == "horse" or kind == "suicide" or kind == "assassin" or kind == "heal" or kind == "level" or kind == "hero"


# Two-letter coat keys. The owned list is one Firestore string of at most 240 characters.
static func _night_table() -> Dictionary:
	return {
		"sword": "sn",
		"archer": "ar",
		"shield": "sh",
		"saber": "sa",
		"lancer": "ln",
		"berserker": "bk",
		"horse": "ho",
		"suicide": "su",
		"assassin": "as",
		"heal": "he",
		"level": "lv",
	}


static func night_code(kind: String) -> String:
	return str(_night_table().get(kind, ""))


static func night_kind(code: String) -> String:
	var table := _night_table()
	for kind in table.keys():
		if str(table[kind]) == code:
			return str(kind)
	return ""


static func dress_foe(look: Dictionary) -> Dictionary:
	if is_human_body(str(look.get("paint", ""))):
		return as_human(look)
	return as_monster(look)


static func look(kind: String) -> Dictionary:
	var dress := ""
	if kind == "hero" and hero_dress != "":
		dress = hero_dress
	elif bool(night_on.get(kind, false)):
		dress = "night"
	elif bool(school_on.get(kind, false)):
		dress = "school"
	elif kind == "hero" and hero_dress == "school":
		dress = "school"
	var sheet := false
	if dress == "" and sheet_on.has(kind):
		sheet = bool(sheet_on[kind])
	return look_as(kind, sheet, kind == "saber" and saber_navy, dress)


static func look_as(kind: String, sheet: bool, navy: bool, dress: String = "") -> Dictionary:
	var row := _painted(kind)
	row["paint"] = kind
	if dress == "night" and wears_own(kind):
		row["dress"] = "night"
		return row
	if dress == "school" and wears_own(kind):
		row["dress"] = "school"
		return row
	if _fancy_dress(dress):
		var ink := _dress_ink(dress)
		row["dress"] = dress
		row["cloth"] = ink["cloth"]
		row["trim"] = ink["trim"]
		return row
	if sheet:
		var pal := _sheet_row(kind)
		if not pal.is_empty():
			row["skin"] = pal["skin"]
			row["cloth"] = pal["cloth"]
			row["trim"] = pal["trim"]
			row["sheet"] = true
			row["eye"] = pal["eye"]
			row["mask"] = pal["mask"]
			row["bare"] = pal["bare"]
			row["scarf"] = pal["scarf"]
			row["blade"] = pal["blade"]
	return row


static func _painted(kind: String) -> Dictionary:
	match kind:
		"sword":
			return _look(Color("f0c9a0"), Color("1a1e28"), Color("c5ccd6"), "katana", false, "ninja")
		"archer":
			return _look(Color("f0c9a0"), Color("141820"), Color("7dcea0"), "bow", false, "ninja")
		"shield":
			return _look(Color("f0c9a0"), Color("1c1814"), Color("c4a574"), "shield", false, "ninja")
		"saber":
			return _look(Color("f0c9a0"), Color("1a1216"), Color("c44536"), "nodachi", false, "ninja")
		"lancer":
			return _look(Color("f0c9a0"), Color("161820"), Color("9aa4d4"), "spear", false, "ninja")
		"berserker":
			return _look(Color("e7b090"), Color("2a1210"), Color("e6c36a"), "axe", false, "ninja")
		"horse":
			return _look(Color("f0c9a0"), Color("1a1214"), Color("e6c36a"), "katana", true, "ninja")
		"suicide":
			return _look(Color("e7c2a4"), Color("16141a"), Color("e24b3b"), "bomb", false, "ninja")
		"assassin":
			return _look(Color("c9b8d4"), Color("1a1422"), Color("b794f6"), "dagger", false, "ninja")
		"heal":
			return _look(Color("f0c9a0"), Color("d7ddd8"), Color("7ec8b3"), "staff", false, "ninja")
		"level":
			return _look(Color("f0c9a0"), Color("e6d7b0"), Color("a56b2b"), "scroll", false, "ninja")
		"absorber":
			return _look(Color("d7c4ea"), Color("2a1848"), Color("7ec8ff"), "staff", false, "ninja")
		"hero":
			return _look(Color("f3d2b0"), Color("f4efe4"), Color("c44536"), "katana", false, "ninja")
		"walker":
			return _look(Color("e0c2a0"), Color("4e5a3a"), Color("8d97a3"), "shortsword", false, "soldier")
		"runner":
			return _look(Color("e0c2a0"), Color("5c6844"), Color("c9c3b2"), "dagger", false, "soldier", false)
		"brute":
			return _look(Color("e0c2a0"), Color("3a4034"), Color("8a9098"), "hammer", false, "soldier")
		"spitter":
			return _look(Color("e0c2a0"), Color("46503a"), Color("6b7c4a"), "crossbow", false, "soldier")
		"bomber":
			return _look(Color("e7c2a4"), Color("241418"), Color("e24b3b"), "bomb", false, "court")
		"oni":
			return _look(Color("e0c2a0"), Color("3d3428"), Color("e6c36a"), "polearm", false, "soldier")
		"howler":
			return _look(Color("c4a882"), Color("6a4a32"), Color("e6c36a"), "hammer", false, "beast")
		"viper":
			return _look(Color("d7e2a8"), Color("3d6a45"), Color("c44536"), "spear", false, "beast")
		"storm":
			return _look(Color("d5e8f6"), Color("1c2438"), Color("7ec8ff"), "staff", false, "beast")
		"herald":
			return _look(Color("e6c36a"), Color("4a3048"), Color("e6c36a"), "staff", false, "beast")
		"shell":
			return _look(Color("8a9a78"), Color("7a8490"), Color("d7dde6"), "hammer", false, "beast")
		"boss":
			return _look(Color("e0c2a0"), Color("241c16"), Color("e6c36a"), "polearm", false, "soldier")
		"spear":
			return _soldier(Color("3e4c62"), Color("c44536"), "spear", "cap", true)
		"scout":
			return _soldier(Color("6d7a52"), Color("e7c07a"), "dagger", "hood", false)
		"guard":
			return _soldier(Color("2a3140"), Color("9aa4b0"), "hammer", "heavy", true)
		"crossbow":
			return _soldier(Color("4a4034"), Color("6b7c4a"), "crossbow", "kettle", true)
		"satchel":
			return _soldier(Color("5c4034"), Color("e24b3b"), "bomb", "bare", false)
		"captain":
			return _soldier(Color("241c18"), Color("e6c36a"), "polearm", "crest", true)
		"general":
			return _soldier(Color("1a1612"), Color("f0d78c"), "polearm", "crest", true)
		"knives":
			return _look(Color("e7c2a4"), Color("9a3030"), Color("e6c36a"), "dagger", false, "court")
		"firebow":
			return _look(Color("e7c2a4"), Color("2a2420"), Color("e24b3b"), "bow", false, "court")
		"fan":
			return _look(Color("e7c2a4"), Color("efe2c4"), Color("5d8a48"), "staff", false, "court")
		"ward":
			return _look(Color("e7c2a4"), Color("243044"), Color("d7b56a"), "shield", false, "court")
		"javelin":
			return _look(Color("e7c2a4"), Color("243048"), Color("c4a574"), "spear", false, "court")
		"drum":
			return _look(Color("e7c2a4"), Color("6a3a55"), Color("e6c36a"), "staff", false, "court")
		"crow":
			return _look(Color("1c1e24"), Color("16181e"), Color("e6c36a"), "spear", false, "court")
		"cow":
			return _look(Color("8a5a32"), Color("f0e2c8"), Color("f4efe4"), "spear", false, "court")
		"smog":
			return _look(Color("e7c2a4"), Color("c9a227"), Color("f4efe4"), "staff", false, "court")
		"buck":
			return _look(Color("e7c2a4"), Color("3a4654"), Color("d7b56a"), "crossbow", false, "court")
		"scope":
			return _look(Color("e7c2a4"), Color("3d4a38"), Color("8d97a3"), "bow", false, "court")
		"aria":
			return _look(Color("e7c2a4"), Color("6a3a55"), Color("f4efe4"), "staff", false, "court")
		"moth":
			return _look(Color("d7c4a2"), Color("5c4a38"), Color("e6c36a"), "spear", false, "beast")
		"elder":
			return _look(Color("e6d3c0"), Color("4a4038"), Color("c9c3b2"), "hammer", false, "beast")
		"glut":
			return _look(Color("c4a070"), Color("6a4030"), Color("e24b3b"), "hammer", false, "beast")
		"brood":
			return _look(Color("2a2428"), Color("3a3038"), Color("c44536"), "dagger", false, "beast")
		"ling":
			return _look(Color("2a2428"), Color("4a3840"), Color("e24b3b"), "dagger", false, "beast")
		_:
			return _look(Color("f0c9a0"), Color("1a1e28"), Color("c5ccd6"), "katana", false, "ninja")


static func call_id(paint: String) -> String:
	match paint:
		"sword":
			return "call_say_sword"
		"archer":
			return "call_say_archer"
		"shield":
			return "call_say_shield"
		"saber":
			return "call_say_saber"
		"lancer":
			return "call_say_lancer"
		"berserker":
			return "call_say_berserker"
		"brute":
			return "call_heavy"
		"horse":
			return "call_say_rider"
		"suicide":
			return "call_say_bomb"
		"bomber":
			return "call_bomb"
		"assassin":
			return "call_say_assassin"
		"heal":
			return "call_say_heal"
		"level":
			return "call_say_level"
		"walker", "runner", "spitter":
			return "call_dead"
		"spear":
			return "call_spear"
		"scout":
			return "call_blade"
		"guard":
			return "call_heavy"
		"crossbow":
			return "call_bow"
		"satchel":
			return "call_bomb"
		"howler", "shell":
			return "call_heavy"
		"viper", "herald":
			return "call_dead"
		"storm":
			return "call_magic"
		"oni", "boss", "captain", "general":
			return "call_oni"
		"knives":
			return "call_blade"
		"firebow":
			return "call_bow"
		"fan", "drum":
			return "call_magic"
		"ward":
			return "call_heavy"
		"javelin":
			return "call_spear"
		"crow":
			return "call_horse"
		"cow":
			return "call_heavy"
		"smog", "aria":
			return "call_magic"
		"buck":
			return "call_bow"
		"scope":
			return "call_spear"
		"moth", "ling":
			return "call_blade"
		"elder":
			return "call_dead"
		"glut", "brood":
			return "call_heavy"
		"hero":
			return "call_hero"
		_:
			return "call_blade"


static func hit_id(weapon: String) -> String:
	match weapon:
		"bow", "crossbow":
			return "hit_bow"
		"shield", "axe", "hammer", "club", "bomb":
			return "hit_blunt"
		"spear", "polearm":
			return "hit_pierce"
		"staff", "scroll":
			return "hit_magic"
		_:
			return "hit_blade"


static func contact_beat(weapon: String) -> int:
	match weapon:
		"bow", "crossbow":
			return 3
		_:
			return 2


# The picture eases into the contact pose. Ranged shots leave as the string
# opens. Every other hit lands once the weapon has arrived.
static func strike_due(weapon: String, beat: int, along: float) -> bool:
	var contact := contact_beat(weapon)
	if beat > contact:
		return true
	if beat < contact:
		return false
	if weapon == "bow" or weapon == "crossbow":
		return along >= 0.08
	return along >= 0.55


static func cycle_time(paint: String) -> float:
	if paint == "runner" or paint == "scout":
		return 0.62
	return 0.92


static func call_pitch(paint: String) -> float:
	match paint:
		"sword", "archer", "shield", "saber", "lancer", "berserker", "horse", "suicide", "assassin", "heal", "level":
			return 1.0
		"runner":
			return 1.16
		"spitter":
			return 1.08
		"bomber":
			return 0.92
		"brute":
			return 0.86
		"howler":
			return 0.78
		"viper":
			return 1.24
		"storm":
			return 1.04
		"herald":
			return 0.82
		"shell":
			return 0.7
		"walker", "spear":
			return 0.94
		"scout":
			return 1.16
		"guard":
			return 0.86
		"crossbow":
			return 1.08
		"satchel":
			return 0.92
		"captain", "general":
			return 0.88
		"knives":
			return 1.05
		"firebow":
			return 1.12
		"fan":
			return 0.96
		"ward":
			return 0.74
		"javelin":
			return 0.9
		"drum":
			return 1.08
		"crow":
			return 1.18
		"cow":
			return 0.82
		"smog":
			return 0.9
		"buck":
			return 0.86
		"scope":
			return 0.78
		"aria":
			return 1.14
		"moth":
			return 1.2
		"elder":
			return 0.84
		"glut":
			return 0.7
		"brood":
			return 0.92
		"ling":
			return 1.28
		_:
			return 1.0


static func is_human_body(paint: String) -> bool:
	if _is_court(paint):
		return true
	return paint == "spear" or paint == "scout" or paint == "guard" or paint == "crossbow" or paint == "satchel" or paint == "captain" or paint == "general"


static func _soldier(cloth: Color, trim: Color, weapon: String, helm: String, pack: bool) -> Dictionary:
	var row := _look(Color("e7c2a4"), cloth, trim, weapon, false, "soldier", pack)
	row["sash"] = true
	row["helm"] = helm
	return row


static func _look(skin: Color, cloth: Color, trim: Color, weapon: String, mount: bool, faction: String, pack: bool = true) -> Dictionary:
	return {
		"skin": skin,
		"cloth": cloth,
		"trim": trim,
		"weapon": weapon,
		"mount": mount,
		"faction": faction,
		"pack": pack,
	}


static func _palette(skin: Color, cloth: Color, trim: Color, eye: Color, mask: Color, bare: bool, scarf: Color, blade: Color) -> Dictionary:
	return {
		"skin": skin,
		"cloth": cloth,
		"trim": trim,
		"eye": eye,
		"mask": mask,
		"bare": bare,
		"scarf": scarf,
		"blade": blade,
	}


static func _sheet_row(kind: String) -> Dictionary:
	var none := Color(0, 0, 0, 0)
	match kind:
		"sword":
			return _palette(Color("d8dbe2"), Color("1c1e24"), Color("c5ccd6"), Color("f4f6f8"), Color("16181c"), false, none, Color("d5dbe3"))
		"archer":
			return _palette(Color("d8dbe2"), Color("1a1e24"), Color("2f9e44"), Color("7dff6a"), Color("14161a"), false, Color("2f9e44"), Color("c8b48a"))
		"shield":
			return _palette(Color("e7c2a4"), Color("5c3d24"), Color("e2b034"), Color("f0c14a"), Color("1a140e"), false, none, Color("e2b034"))
		"saber":
			return _palette(Color("1a1214"), Color("1a1216"), Color("c44536"), Color("e23b3b"), Color("141214"), false, Color("c44536"), Color("2c2c32"))
		"lancer":
			return _palette(Color("d8dbe2"), Color("1a2744"), Color("3d7ec9"), Color("7ecbff"), Color("101820"), false, none, Color("d5dbe3"))
		"berserker":
			return _palette(Color("e7b090"), Color("7a1f2b"), Color("e2b034"), Color("f0c14a"), Color("1a1214"), true, Color("8e2430"), Color("e2b034"))
		"horse":
			return _palette(Color("1a1c22"), Color("1a1c22"), Color("e2b034"), Color("f0c14a"), Color("14161a"), false, none, Color("e2b034"))
		"suicide":
			return _palette(Color("1a1214"), Color("1a1216"), Color("c44536"), Color("e23b3b"), Color("141214"), false, Color("c44536"), Color("1a1214"))
		"assassin":
			return _palette(Color("c9b8d4"), Color("4a2d78"), Color("c9a0ff"), Color("d7b4ff"), Color("1a1224"), false, none, Color("c9a0ff"))
		"heal":
			return _palette(Color("f4f1ea"), Color("f4f7f8"), Color("1aa6a6"), Color("3ee0e0"), Color("f7f7f4"), false, none, Color("3ee0e0"))
		"level":
			return _palette(Color("e6c9a0"), Color("e6d3a8"), Color("a56b2b"), Color("f0c14a"), Color("1a140e"), false, none, Color("f3e6c4"))
		"hero":
			return _palette(Color("f3d2b0"), Color("f4efe4"), Color("c44536"), Color("e23b3b"), Color("1a1214"), false, Color("c44536"), Color("d5dbe3"))
		_:
			return {}


static func _paint_sheet(ci: CanvasItem, look: Dictionary, chest: Vector2, rear: Vector2, front: Vector2, tip: Vector2, step: float, ground: float, phase: String, beat: int, t: float, cycle: String, snap: float, mount: bool, flash: float, drop: float) -> void:
	var cloth: Color = look["cloth"] as Color
	var trim: Color = look["trim"] as Color
	var skin: Color = look["skin"] as Color
	var eye: Color = look["eye"] as Color
	var mask: Color = look["mask"] as Color
	var blade: Color = look["blade"] as Color
	var scarf: Color = look["scarf"] as Color
	var bare: bool = bool(look["bare"])
	if flash > 0.0:
		var wash := clampf(flash * 4.0, 0.0, 0.72)
		skin = skin.lerp(Color.WHITE, wash)
		cloth = cloth.lerp(Color.WHITE, wash)
		trim = trim.lerp(Color.WHITE, wash)
		eye = eye.lerp(Color.WHITE, wash)
		blade = blade.lerp(Color.WHITE, wash)
	var paint := str(look.get("paint", ""))
	if mount:
		_part_horse(ci, trim, step, drop)
	if scarf.a > 0.2:
		_part_scarf(ci, chest, snap, scarf, false)
	if paint == "archer":
		_part_quiver(ci, chest, trim)
	var pants := cloth.darkened(0.28)
	if cloth.get_luminance() > 0.55:
		pants = Color("2c261e")
	var wraps := 2 if paint == "heal" else 1
	if mount:
		_part_leg(ci, chest + Vector2(-4.0, 9.0), chest + Vector2(-5.0 - step * 3.0, 17.0), pants, trim, wraps)
	else:
		_part_leg(ci, chest + Vector2(-4.0, 11.0), Vector2(-5.0 - step * 11.0, ground), pants, trim, wraps)
	_part_cloth(ci, chest, cloth, trim, bare, paint)
	if mount:
		_part_leg(ci, chest + Vector2(3.0, 9.0), chest + Vector2(7.0 + step * 3.0, 17.0), pants.lightened(0.06), trim, wraps)
	else:
		_part_leg(ci, chest + Vector2(3.0, 11.0), Vector2(6.0 + step * 12.0, ground), pants.lightened(0.06), trim, wraps)
	if paint == "shield":
		_part_hip_sword(ci, chest, trim)
	var head := chest + Vector2(1.6, -16.0)
	_part_hood(ci, head, cloth, trim, eye, mask, phase, paint)
	if scarf.a > 0.2:
		_part_scarf(ci, chest, snap, scarf, true)
	var sleeve := cloth.darkened(0.1)
	var glove := sleeve.lightened(0.24)
	if bare:
		sleeve = skin
		glove = skin.lightened(0.08)
	elif cloth.get_luminance() > 0.55:
		glove = skin
	_part_arm(ci, chest + Vector2(-4.0, -1.0), rear, sleeve, glove, trim, bare)
	_part_arm(ci, chest + Vector2(5.0, -4.0), front, sleeve.lightened(0.05), glove, trim, bare)
	_part_weapon(ci, cycle, phase, beat, t, chest, rear, front, tip, ground, trim, cloth, blade)


static func _part_hood(ci: CanvasItem, at: Vector2, cloth: Color, trim: Color, eye: Color, mask: Color, phase: String, paint: String) -> void:
	_ellipse(ci, at + Vector2(-4.6, 2.4), 9.4, 10.0, cloth.darkened(0.4))
	_ellipse(ci, at + Vector2(1.4, 0.6), 8.0, 8.8, cloth)
	_ellipse(ci, at + Vector2(4.0, -2.2), 3.6, 4.4, cloth.lightened(0.14))
	_poly(ci, PackedVector2Array([
		at + Vector2(0.2, -6.2),
		at + Vector2(3.6, -11.0),
		at + Vector2(7.2, -4.2),
	]), cloth.darkened(0.08))
	_line(ci, at + Vector2(1.4, -8.6), at + Vector2(5.4, -5.2), trim, 1.6)
	_poly(ci, PackedVector2Array([
		at + Vector2(-0.4, -4.2),
		at + Vector2(2.4, -5.4),
		at + Vector2(7.6, -1.6),
		at + Vector2(8.0, 3.8),
		at + Vector2(5.0, 5.0),
		at + Vector2(1.0, 0.6),
	]), trim)
	_ellipse(ci, at + Vector2(4.2, 1.4), 4.6, 3.5, mask)
	_ellipse(ci, at + Vector2(3.6, 0.2), 3.2, 1.5, mask.darkened(0.18))
	_part_mark(ci, at, paint, trim, eye)
	if phase == "hurt" or phase == "fall":
		_line(ci, at + Vector2(2.2, 0.6), at + Vector2(6.4, 1.4), Color("f4f4f0"), 1.4)
		return
	_dot(ci, at + Vector2(5.0, 0.2), 2.5, Color(eye.r, eye.g, eye.b, 0.38))
	_dot(ci, at + Vector2(5.0, 0.4), 1.45, eye)
	_dot(ci, at + Vector2(5.5, 0.0), 0.5, Color("f7f7f4"))


static func _part_mark(ci: CanvasItem, at: Vector2, paint: String, trim: Color, eye: Color) -> void:
	var o := at + Vector2(-6.5, -1.0)
	match paint:
		"hero":
			_line(ci, o + Vector2(0.0, -3.0), o + Vector2(1.4, -0.6), trim, 1.5)
			_line(ci, o + Vector2(1.4, -0.6), o + Vector2(0.2, 1.6), trim, 1.5)
		"sword":
			_poly(ci, PackedVector2Array([
				o + Vector2(1.2, -2.2),
				o + Vector2(2.8, 0.0),
				o + Vector2(1.2, 2.2),
				o + Vector2(-0.4, 0.0),
			]), trim)
		"saber", "suicide", "level":
			_poly(ci, PackedVector2Array([
				o + Vector2(1.2, -3.2),
				o + Vector2(2.6, -0.4),
				o + Vector2(1.2, 0.6),
				o + Vector2(0.0, -0.6),
			]), trim.lightened(0.12))
		"lancer":
			_line(ci, o + Vector2(1.2, -2.8), o + Vector2(1.2, 0.4), eye, 1.6)
			_line(ci, o + Vector2(-0.4, -0.8), o + Vector2(2.8, -0.8), trim, 1.5)
		"berserker":
			_line(ci, o + Vector2(-0.6, -0.4), o + Vector2(0.4, -2.8), trim, 1.6)
			_line(ci, o + Vector2(0.4, -2.8), o + Vector2(1.4, -0.4), trim, 1.6)
			_line(ci, o + Vector2(1.4, -0.4), o + Vector2(2.6, -2.6), trim.lightened(0.15), 1.5)
		"horse":
			_line(ci, o + Vector2(1.2, -2.4), o + Vector2(1.2, 1.6), trim, 1.4)
			_line(ci, o + Vector2(-0.6, -0.4), o + Vector2(3.0, -0.4), trim, 1.4)
		"assassin":
			_dot(ci, o + Vector2(0.2, -1.2), 1.1, eye)
			_dot(ci, o + Vector2(2.4, -1.2), 1.1, eye)
			_poly(ci, PackedVector2Array([
				o + Vector2(1.3, 0.2),
				o + Vector2(2.2, 2.0),
				o + Vector2(0.4, 2.0),
			]), trim)
		"heal":
			_line(ci, o + Vector2(1.2, -2.2), o + Vector2(1.2, 1.8), trim, 1.7)
			_line(ci, o + Vector2(-0.6, -0.2), o + Vector2(3.0, -0.2), trim, 1.7)
		"shield":
			_poly(ci, PackedVector2Array([
				o + Vector2(1.2, -2.6),
				o + Vector2(3.0, 0.2),
				o + Vector2(1.2, 1.4),
				o + Vector2(-0.6, 0.2),
			]), trim)
		_:
			pass


static func _part_cloth(ci: CanvasItem, chest: Vector2, cloth: Color, trim: Color, bare: bool, _paint: String) -> void:
	var wide := 9.4 if bare else 7.6
	_poly(ci, PackedVector2Array([
		chest + Vector2(-wide - 1.4, -5.0),
		chest + Vector2(wide - 2.0, -4.0),
		chest + Vector2(wide - 1.0, 10.0),
		chest + Vector2(-wide + 0.4, 11.0),
	]), cloth.darkened(0.32))
	_poly(ci, PackedVector2Array([
		chest + Vector2(-wide, -7.2),
		chest + Vector2(wide, -5.6),
		chest + Vector2(wide + 0.8, 8.6),
		chest + Vector2(2.2, 13.4),
		chest + Vector2(-wide + 1.2, 11.6),
	]), cloth)
	_poly(ci, PackedVector2Array([
		chest + Vector2(1.2, -6.2),
		chest + Vector2(wide - 0.4, -5.2),
		chest + Vector2(wide + 0.2, 7.4),
		chest + Vector2(2.6, 11.0),
	]), cloth.lightened(0.12))
	_ellipse(ci, chest + Vector2(1.0, 1.4), 4.6, 6.0, trim.darkened(0.06))
	_ellipse(ci, chest + Vector2(0.0, -0.2), 2.0, 2.2, trim.lightened(0.26))


static func _part_leg(ci: CanvasItem, hip: Vector2, foot: Vector2, pants: Color, _trim: Color, _wraps: int) -> void:
	_oval_leg(ci, hip, foot, pants)


static func _part_arm(ci: CanvasItem, shoulder: Vector2, hand: Vector2, sleeve: Color, glove: Color, trim: Color, bare: bool) -> void:
	var delta := hand - shoulder
	var mid := (shoulder + hand) * 0.5
	var elbow := mid + Vector2(-2.0, 3.0)
	if delta.length() > 3.0:
		var perp := Vector2(-delta.y, delta.x).normalized()
		if perp.y < 0.0:
			perp = -perp
		if perp.x > 0.15:
			perp = -perp
		elbow = mid + perp * clampf(delta.length() * 0.16, 2.4, 6.0)
	var upper := 4.0 if bare else 3.2
	var fore := 3.6 if bare else 2.8
	_line(ci, shoulder, elbow, sleeve.darkened(0.08), upper)
	_ellipse(ci, elbow, 2.1, 1.8, sleeve.lightened(0.08))
	_line(ci, elbow, hand, sleeve.lightened(0.06), fore)
	_line(ci, shoulder + Vector2(0.6, -0.4), elbow, sleeve.lightened(0.18), 1.1)
	var wrist := hand.lerp(elbow, 0.22)
	_line(ci, wrist + Vector2(-1.6, 1.2), wrist + Vector2(1.8, -0.8), trim, 1.6)
	_ellipse(ci, hand, 2.5, 2.1, glove)
	_ellipse(ci, hand + Vector2(0.8, -0.6), 1.1, 0.8, glove.lightened(0.2))
	if bare:
		_ellipse(ci, wrist, 2.2, 1.5, trim)
		_line(ci, wrist + Vector2(-1.8, 0.4), wrist + Vector2(1.8, -0.2), trim.lightened(0.25), 1.1)


static func _part_scarf(ci: CanvasItem, chest: Vector2, snap: float, color: Color, knot: bool) -> void:
	var neck := chest + Vector2(0.4, -8.0)
	if knot:
		_ellipse(ci, neck, 5.2, 2.4, color)
		_ellipse(ci, neck + Vector2(1.2, 0.4), 2.2, 1.2, color.darkened(0.12))
		return
	var end := chest + Vector2(-16.0, 6.0)
	var flap := end + Vector2(-3.0, 8.0)
	if snap > 12.0:
		end = chest + Vector2(12.0 + snap * 0.28, 4.0)
		flap = end + Vector2(5.0, 8.0)
	_line(ci, neck, end, color.darkened(0.18), 4.6)
	_line(ci, neck, end, color, 2.8)
	_line(ci, end, flap, color.darkened(0.1), 3.4)
	_line(ci, neck + Vector2(0.6, -0.8), end + Vector2(0.4, -1.0), color.lightened(0.18), 1.2)


static func _part_quiver(ci: CanvasItem, chest: Vector2, trim: Color) -> void:
	var wood := Color("6b4a32")
	_box(ci, Rect2(chest.x - 16.0, chest.y - 9.0, 7.0, 15.0), wood.darkened(0.2))
	_box(ci, Rect2(chest.x - 15.0, chest.y - 8.0, 5.0, 13.0), wood)
	_line(ci, chest + Vector2(-14.5, -8.0), chest + Vector2(-11.0, 4.0), wood.lightened(0.18), 1.2)
	_line(ci, chest + Vector2(-13.0, -8.0), chest + Vector2(-6.0, -2.0), trim.darkened(0.25), 1.4)
	_line(ci, chest + Vector2(-13.5, -12.0), chest + Vector2(-11.0, -7.0), trim, 1.6)
	_line(ci, chest + Vector2(-15.0, -11.0), chest + Vector2(-12.4, -7.4), trim.lightened(0.2), 1.3)
	_line(ci, chest + Vector2(-12.2, -12.4), chest + Vector2(-10.2, -7.2), Color("c8b48a"), 1.2)


static func _part_hip_sword(ci: CanvasItem, chest: Vector2, trim: Color) -> void:
	var hilt := chest + Vector2(1.0, 8.0)
	var end := chest + Vector2(9.0, 16.0)
	_line(ci, hilt, end, Color("1a140e"), 2.4)
	_line(ci, hilt + Vector2(0.6, 0.4), end, Color("c8b48a"), 1.1)
	_dot(ci, hilt, 1.6, trim)
	_dot(ci, end, 1.3, trim.lightened(0.2))


static func _part_weapon(ci: CanvasItem, cycle: String, phase: String, beat: int, t: float, chest: Vector2, rear: Vector2, front: Vector2, tip: Vector2, ground: float, trim: Color, cloth: Color, blade: Color) -> void:
	var steel := blade
	if steel.a < 0.01:
		steel = trim.lightened(0.28)
	match cycle:
		"bow":
			_part_bow(ci, beat, t, front, rear, trim)
		"shield":
			_part_shield(ci, front, trim)
		"spear", "polearm":
			_part_spear(ci, rear, tip, steel, trim)
		"axe":
			_part_axe(ci, rear, tip, steel)
		"bomb_dive", "bomb_throw":
			_part_bomb(ci, tip, trim, beat, t)
		"staff":
			_part_staff(ci, beat, t, front, tip, ground, steel)
		"scroll":
			_part_scroll(ci, beat, rear, front, steel, trim, cloth)
		"nodachi":
			_part_blade(ci, front, tip, steel, trim, 3.4, true)
		"assassin":
			_part_blade(ci, front, tip, steel, trim, 1.2, false)
		"horse":
			_part_blade(ci, front, tip, steel, trim, 2.6, false)
		_:
			_part_blade(ci, rear, tip, steel, trim, 2.4, false)


static func _part_blade(ci: CanvasItem, hand: Vector2, tip: Vector2, steel: Color, trim: Color, curve: float, dark: bool) -> void:
	var dir := tip - hand
	if dir.length() < 1.0:
		return
	var n := dir.normalized()
	var side := Vector2(-n.y, n.x)
	if side.y > 0.0:
		side = -side
	var mid := hand.lerp(tip, 0.48) + side * curve
	var pommel := hand - n * 6.0
	_line(ci, pommel, hand, Color("2c261e"), 3.3)
	_line(ci, pommel + n * 1.6, hand - n * 1.4, trim, 2.0)
	_dot(ci, pommel, 1.8, trim.lightened(0.16))
	var guard := Vector2(-n.y, n.x) * 4.4
	_line(ci, hand + guard, hand - guard, trim.lightened(0.08), 2.3)
	var edge := steel
	if dark:
		edge = trim
	_line(ci, hand, mid, steel.darkened(0.16), 3.8)
	_line(ci, mid, tip, steel, 3.2)
	_line(ci, hand + side * 1.1, mid + side * 0.7, edge.lightened(0.22), 1.3)
	_line(ci, mid + side * 0.7, tip, edge.lightened(0.28), 1.15)
	_dot(ci, tip, 1.25, steel.lightened(0.4))


static func _part_bow(ci: CanvasItem, beat: int, t: float, front: Vector2, rear: Vector2, trim: Color) -> void:
	var wood := Color("6b4a32")
	_arc(ci, front + Vector2(-0.6, 0.0), 14.4, -1.25, 1.25, 16, wood.darkened(0.25), 3.4)
	_arc(ci, front, 14.0, -1.2, 1.2, 16, wood, 2.4)
	var top := front + Vector2(1.0, -14.0)
	var bot := front + Vector2(1.0, 14.0)
	_dot(ci, top, 1.7, trim)
	_dot(ci, bot, 1.7, trim)
	_dot(ci, front, 1.8, trim.darkened(0.08))
	var released := beat >= 3
	var string_at := front + Vector2(-2.0, 0.0)
	if beat >= 1 and not released:
		string_at = rear
	var cord := Color("f3e6c8")
	_line(ci, top, string_at, cord, 1.2)
	_line(ci, string_at, bot, cord, 1.2)
	if released:
		var fly := front + Vector2(lerpf(8.0, 30.0, t), -1.0)
		_line(ci, front + Vector2(5.0, 0.0), fly, cord, 1.3)
		_point(ci, fly, front, trim)
		return
	var aim := front - rear
	if aim.length() < 1.0:
		aim = Vector2(10.0, 0.0)
	aim = aim.normalized() * (12.0 if beat >= 1 else 8.0)
	_line(ci, rear - aim.normalized() * 2.0, rear + aim, cord, 1.3)
	_point(ci, rear + aim, rear, trim)
	var nock := rear - aim.normalized() * 2.0
	_line(ci, nock + Vector2(-1.4, -1.6), nock, trim, 1.2)
	_line(ci, nock + Vector2(-1.2, 1.6), nock, trim.lightened(0.15), 1.1)


static func _part_shield(ci: CanvasItem, hand: Vector2, trim: Color) -> void:
	var at := hand + Vector2(7.0, 1.0)
	var wood := Color("6b4a32")
	_ellipse(ci, at + Vector2(1.2, 1.4), 12.2, 14.2, trim.darkened(0.35))
	_ellipse(ci, at, 12.0, 14.0, trim)
	_ellipse(ci, at + Vector2(-0.4, -0.4), 9.2, 11.0, wood)
	_ellipse(ci, at + Vector2(-2.2, -2.0), 4.0, 5.0, wood.lightened(0.12))
	_line(ci, at + Vector2(-3.2, -8.4), at + Vector2(-3.2, 8.4), wood.darkened(0.18), 1.3)
	_line(ci, at + Vector2(2.4, -8.0), at + Vector2(2.4, 8.0), wood.lightened(0.16), 1.2)
	_ellipse(ci, at, 3.4, 3.4, trim)
	_ellipse(ci, at + Vector2(-0.6, -0.6), 1.5, 1.5, trim.lightened(0.32))
	_dot(ci, at + Vector2(0.0, -8.6), 1.1, trim.lightened(0.25))
	_dot(ci, at + Vector2(0.0, 8.6), 1.1, trim.darkened(0.1))
	_dot(ci, at + Vector2(-7.4, 0.0), 1.0, trim.lightened(0.12))
	_dot(ci, at + Vector2(7.4, 0.0), 1.0, trim.lightened(0.12))


static func _part_spear(ci: CanvasItem, rear: Vector2, tip: Vector2, steel: Color, trim: Color) -> void:
	var dir := tip - rear
	if dir.length() < 1.0:
		return
	var n := dir.normalized()
	var side := Vector2(-n.y, n.x)
	var butt := rear - n * 12.0
	var neck := tip - n * 7.0
	_line(ci, butt, neck, Color("8a6a42"), 3.4)
	_line(ci, butt, neck, Color("c8b48a"), 1.5)
	_dot(ci, butt, 1.8, trim)
	_line(ci, neck + side * 2.2, neck - side * 2.2, trim, 2.0)
	_poly(ci, PackedVector2Array([
		neck + side * 2.4,
		tip + n * 1.5,
		neck - side * 2.4,
	]), steel)
	_line(ci, neck, tip, steel.lightened(0.32), 1.1)


static func _part_axe(ci: CanvasItem, rear: Vector2, tip: Vector2, steel: Color) -> void:
	var dir := tip - rear
	if dir.length() < 1.0:
		dir = Vector2(0.0, -1.0)
	dir = dir.normalized()
	var side := Vector2(-dir.y, dir.x)
	_line(ci, rear, tip - dir * 2.0, Color("5c4030"), 3.6)
	_line(ci, rear, tip - dir * 2.0, Color("c8b48a"), 1.4)
	_dot(ci, rear, 1.7, steel.darkened(0.2))
	_poly(ci, PackedVector2Array([
		tip - dir * 4.0,
		tip + side * 12.0,
		tip + dir * 8.0 + side * 3.0,
		tip + dir * 2.0 - side * 2.0,
	]), steel.darkened(0.22))
	_poly(ci, PackedVector2Array([
		tip - dir * 2.4,
		tip + side * 9.5,
		tip + dir * 6.2 + side * 2.2,
		tip + dir * 1.2 - side * 1.2,
	]), steel)
	_poly(ci, PackedVector2Array([
		tip + side * 2.0,
		tip + side * 5.2,
		tip + side * 3.6 + dir * 1.4,
	]), Color("3a2a14"))
	_line(ci, tip + side * 7.0, tip + side * 2.0, steel.lightened(0.3), 1.2)


static func _part_bomb(ci: CanvasItem, tip: Vector2, trim: Color, beat: int, t: float) -> void:
	var body := Color("1a1214")
	_ellipse(ci, tip + Vector2(1.0, 1.2), 7.2, 7.2, body.darkened(0.2))
	_ellipse(ci, tip, 6.6, 6.6, body)
	_ellipse(ci, tip + Vector2(-1.8, -1.8), 2.4, 2.0, body.lightened(0.22))
	_line(ci, tip + Vector2(-5.0, 0.4), tip + Vector2(5.0, -0.2), trim, 2.2)
	var fuse := tip + Vector2(2.2, -6.2)
	_line(ci, tip + Vector2(1.0, -4.4), fuse, Color("c8b48a"), 1.4)
	var spark := fuse + Vector2(1.2, -2.2 - float(beat) * 0.4)
	if beat >= 3:
		spark += Vector2(t * 2.0, -t * 2.0)
	_dot(ci, spark, 2.2, Color("f2d38a"))
	_dot(ci, spark + Vector2(0.6, -0.4), 1.0, Color("fff6d8"))


static func _part_staff(ci: CanvasItem, beat: int, t: float, front: Vector2, tip: Vector2, ground: float, gem: Color) -> void:
	var foot := Vector2(front.x, ground)
	_line(ci, foot, tip, Color("5c4030"), 3.2)
	_line(ci, foot + Vector2(1.1, 0.0), tip + Vector2(-0.6, 0.0), Color("8a6244"), 1.5)
	var side := Vector2(3.2, 0.0)
	_poly(ci, PackedVector2Array([
		tip + Vector2(0.0, -6.2),
		tip + side + Vector2(0.4, -0.4),
		tip + Vector2(0.0, 3.6),
		tip - side,
	]), gem.darkened(0.12))
	_poly(ci, PackedVector2Array([
		tip + Vector2(-0.4, -4.6),
		tip + Vector2(1.6, -0.6),
		tip + Vector2(-0.2, 2.2),
		tip + Vector2(-2.0, -0.8),
	]), gem.lightened(0.18))
	_dot(ci, tip + Vector2(-0.6, -1.6), 1.2, Color("f7fffe"))
	_dot(ci, tip, 5.2, Color(gem.r, gem.g, gem.b, 0.22))
	if beat == 2:
		var fly := tip.lerp(tip + Vector2(34.0, 6.0), t)
		_dot(ci, fly, 3.4, Color(gem.r, gem.g, gem.b, 0.7))
		_dot(ci, fly, 1.4, Color(1, 1, 1, 0.85))


static func _part_scroll(ci: CanvasItem, beat: int, rear: Vector2, front: Vector2, paper: Color, trim: Color, cloth: Color) -> void:
	var mid := (front + rear) * 0.5
	var span := front.distance_to(rear)
	if span < 11.0:
		_box(ci, Rect2(mid.x - 3.4, mid.y - 8.4, 6.8, 16.8), trim.darkened(0.2))
		_box(ci, Rect2(mid.x - 2.4, mid.y - 6.6, 4.8, 13.2), paper)
		_line(ci, mid + Vector2(0.0, -6.6), mid + Vector2(0.0, 6.6), trim, 1.3)
		return
	var left := minf(front.x, rear.x)
	var top := mid.y - 7.2
	_box(ci, Rect2(left - 1.4, top - 1.2, span + 2.8, 16.8), trim.darkened(0.15))
	_box(ci, Rect2(left, top, span, 14.4), paper)
	_box(ci, Rect2(left, top, 3.2, 14.4), trim)
	_box(ci, Rect2(left + span - 3.2, top, 3.2, 14.4), trim.darkened(0.08))
	var ink := cloth.darkened(0.45)
	_line(ci, Vector2(left + 5.0, mid.y - 2.2), Vector2(left + span - 5.0, mid.y - 2.2), ink, 1.1)
	_line(ci, Vector2(left + 5.0, mid.y + 1.4), Vector2(left + span - 5.0, mid.y + 1.4), ink, 1.1)
	if beat == 2:
		_dot(ci, mid + Vector2(0.0, -12.0), 2.4, trim.lightened(0.25))
		_dot(ci, mid + Vector2(0.6, -11.2), 1.0, Color("fff6d8"))


static func _part_horse(ci: CanvasItem, trim: Color, step: float, drop: float) -> void:
	var base := Vector2(0.0, drop)
	var body := Color("5a3d2e")
	var dark := Color("3a281c")
	var mane := Color("1a120e")
	_line(ci, base + Vector2(-14.0, 7.0), base + Vector2(-24.0, 14.0), mane, 3.2)
	_line(ci, base + Vector2(-15.0, 9.0), base + Vector2(-21.0, 17.0), dark, 2.2)
	_ellipse(ci, base + Vector2(-3.0, 10.0), 17.0, 8.0, dark)
	_ellipse(ci, base + Vector2(1.0, 8.0), 15.0, 6.6, body)
	_ellipse(ci, base + Vector2(4.0, 10.0), 8.0, 3.2, body.lightened(0.1))
	_ellipse(ci, base + Vector2(16.0, 2.0), 6.6, 5.4, dark)
	_ellipse(ci, base + Vector2(17.0, 2.2), 5.4, 4.4, body)
	_line(ci, base + Vector2(14.0, -1.0), base + Vector2(12.0, -7.0), mane, 2.4)
	_line(ci, base + Vector2(16.5, -0.6), base + Vector2(18.5, -6.0), mane, 1.8)
	_ellipse(ci, base + Vector2(21.0, 4.4), 2.6, 1.8, body.lightened(0.08))
	_dot(ci, base + Vector2(19.0, 1.2), 1.1, Color("1a120e"))
	_dot(ci, base + Vector2(19.4, 0.9), 0.45, Color("f4f1ea"))
	_line(ci, base + Vector2(12.0, 3.0), base + Vector2(21.0, 5.0), trim, 1.5)
	_dot(ci, base + Vector2(20.4, 5.2), 1.2, trim.lightened(0.2))
	var hoofs: Array[float] = [-13.0, -3.0, 8.0, 15.0]
	for i in hoofs.size():
		var hx := hoofs[i]
		var gait := step if i % 2 == 0 else -step
		var hip := base + Vector2(hx, 12.0)
		var hoof := Vector2(hx + gait * 7.0, base.y + 22.0)
		_line(ci, hip, hoof, dark, 2.8)
		_ellipse(ci, hoof + Vector2(1.0, 0.4), 2.4, 1.3, Color("12100e"))
	_ellipse(ci, base + Vector2(2.0, 5.0), 7.4, 3.2, Color("8e2430"))
	_ellipse(ci, base + Vector2(2.4, 4.4), 4.2, 1.5, Color("a33a3a"))
	_line(ci, base + Vector2(-5.0, 3.2), base + Vector2(9.0, 3.2), trim, 1.5)
	_line(ci, base + Vector2(-5.0, 7.2), base + Vector2(9.0, 7.2), trim, 1.4)


static func _paint_school(ci: CanvasItem, chest: Vector2, rear: Vector2, front: Vector2, tip: Vector2, step: float, ground: float, phase: String, beat: int, t: float, cycle: String, flash: float, _weapon: String, mount: bool, _trim: Color, who: String) -> void:
	# Jacket, gold buttons, and the torso scarf stay. Head, legs, and equipment
	# are the same drawing as this ninja's New skin.
	if who == "hero":
		_school_hero(ci, chest, rear, front, tip, step, ground, phase, beat, t, cycle, flash)
		return
	_school_sheet(ci, chest, rear, front, tip, step, ground, phase, beat, t, cycle, flash, mount, who)


static func _school_wash(flash: float) -> float:
	if flash <= 0.0:
		return 0.0
	return clampf(flash * 4.0, 0.0, 0.72)


static func _school_hero(ci: CanvasItem, chest: Vector2, rear: Vector2, front: Vector2, tip: Vector2, step: float, ground: float, phase: String, beat: int, t: float, cycle: String, flash: float) -> void:
	var wash := _school_wash(flash)
	var scarf_red := Color("cb322a").lerp(Color.WHITE, wash)
	var scarf_dark := Color("9c2922").lerp(Color.WHITE, wash)
	var navy := Color("25252d").lerp(Color.WHITE, wash)
	var collar := Color("1a1823").lerp(Color.WHITE, wash)
	var button_gold := Color("d6ad44").lerp(Color.WHITE, wash)
	var cream := Color("f6f1e6").lerp(Color.WHITE, wash)
	var shade := Color("e4d8c4").lerp(Color.WHITE, wash)
	var red := Color("d23b32").lerp(Color.WHITE, wash)
	var ink := Color("1c1614").lerp(Color.WHITE, wash)
	var steel := Color("d8dee6").lerp(Color.WHITE, wash)
	var gold := Color("e2b034").lerp(Color.WHITE, wash)
	var wood := Color("8b5a32").lerp(Color.WHITE, wash)
	_school_scarf(ci, chest, step, scarf_red, scarf_dark)
	if cycle == "bow":
		_hero_sheath(ci, chest, ink, red, gold)
	_hero_leg(ci, chest + Vector2(-4.0, 11.0), Vector2(-5.0 - step * 11.0, ground), ink, red)
	_school_jacket(ci, chest, navy, collar, scarf_red)
	_hero_leg(ci, chest + Vector2(3.2, 11.0), Vector2(6.0 + step * 12.0, ground), ink.lightened(0.04), red)
	_hero_hood(ci, chest + Vector2(2.0, -17.2), cream, shade, red, ink, phase)
	_school_arms(ci, chest, rear, front, navy, button_gold)
	if not hold_gear:
		if cycle == "bow":
			_hero_bow(ci, beat, t, front, rear, wood, red, steel, ink)
		else:
			_hero_katana(ci, rear, tip, steel, ink, red, gold)


static func _school_sheet(ci: CanvasItem, chest: Vector2, rear: Vector2, front: Vector2, tip: Vector2, step: float, ground: float, phase: String, beat: int, t: float, cycle: String, flash: float, mount: bool, who: String) -> void:
	var wash := _school_wash(flash)
	var scarf_red := Color("cb322a").lerp(Color.WHITE, wash)
	var scarf_dark := Color("9c2922").lerp(Color.WHITE, wash)
	var navy := Color("25252d").lerp(Color.WHITE, wash)
	var collar := Color("1a1823").lerp(Color.WHITE, wash)
	var button_gold := Color("d6ad44").lerp(Color.WHITE, wash)
	var pal := _sheet_row(who)
	var cloth: Color = pal["cloth"] as Color
	var trim: Color = pal["trim"] as Color
	var eye: Color = pal["eye"] as Color
	var mask: Color = pal["mask"] as Color
	var blade: Color = pal["blade"] as Color
	if wash > 0.0:
		cloth = cloth.lerp(Color.WHITE, wash)
		trim = trim.lerp(Color.WHITE, wash)
		eye = eye.lerp(Color.WHITE, wash)
		blade = blade.lerp(Color.WHITE, wash)
	_school_scarf(ci, chest, step, scarf_red, scarf_dark)
	if who == "archer":
		_part_quiver(ci, chest, trim)
	var pants := cloth.darkened(0.28)
	if cloth.get_luminance() > 0.55:
		pants = Color("2c261e")
	var wraps := 1
	if who == "heal":
		wraps = 2
	var back_hip := chest + Vector2(-4.0, 11.0)
	var back_foot := Vector2(-5.0 - step * 11.0, ground)
	var fore_hip := chest + Vector2(3.0, 11.0)
	var fore_foot := Vector2(6.0 + step * 12.0, ground)
	if mount:
		back_hip = chest + Vector2(-4.0, 9.0)
		back_foot = chest + Vector2(-5.0 - step * 3.0, 17.0)
		fore_hip = chest + Vector2(3.0, 9.0)
		fore_foot = chest + Vector2(7.0 + step * 3.0, 17.0)
	_part_leg(ci, back_hip, back_foot, pants, trim, wraps)
	_school_jacket(ci, chest, navy, collar, scarf_red)
	_part_leg(ci, fore_hip, fore_foot, pants.lightened(0.06), trim, wraps)
	if who == "shield":
		_part_hip_sword(ci, chest, trim)
	_part_hood(ci, chest + Vector2(1.6, -16.0), cloth, trim, eye, mask, phase, who)
	_school_arms(ci, chest, rear, front, navy, button_gold)
	_part_weapon(ci, cycle, phase, beat, t, chest, rear, front, tip, ground, trim, cloth, blade)


static func _school_arms(ci: CanvasItem, chest: Vector2, rear: Vector2, front: Vector2, navy: Color, gold: Color) -> void:
	var apart := front.distance_to(rear)
	var rear_shoulder := chest + Vector2(7.6, 0.4)
	var front_shoulder := chest + Vector2(-5.2, -1.4)
	_school_rod(ci, rear_shoulder, rear, 3.1, navy)
	if apart > 11.0:
		_school_rod(ci, front_shoulder, front, 2.8, navy)
	_school_buttons(ci, chest, gold)


static func _school_scarf(ci: CanvasItem, chest: Vector2, step: float, red: Color, red_dark: Color) -> void:
	var wag: float = step * 2.6
	var neck: Vector2 = chest + Vector2(-1.6, -5.8)
	_poly(ci, PackedVector2Array([
		neck + Vector2(2.0, -2.2),
		neck + Vector2(-8.0, -6.6),
		neck + Vector2(-22.0 + wag, -3.4),
		neck + Vector2(-27.0 + wag, 1.8),
		neck + Vector2(-16.0 + wag * 0.3, 0.2),
		neck + Vector2(-6.0, 1.4),
	]), red)
	_poly(ci, PackedVector2Array([
		neck + Vector2(-7.0, -1.2),
		neck + Vector2(-18.0 + wag * 0.65, 2.0),
		neck + Vector2(-25.0 + wag, 10.0),
		neck + Vector2(-16.0 + wag * 0.3, 11.2),
		neck + Vector2(-7.0, 4.6),
	]), red_dark)


static func _school_jacket(ci: CanvasItem, chest: Vector2, navy: Color, collar: Color, red: Color) -> void:
	_poly(ci, PackedVector2Array([
		chest + Vector2(-8.8, -4.2),
		chest + Vector2(8.2, -5.2),
		chest + Vector2(9.6, 5.6),
		chest + Vector2(2.6, 8.4),
		chest + Vector2(-7.6, 7.8),
	]), navy)
	_poly(ci, PackedVector2Array([
		chest + Vector2(-5.2, -7.8),
		chest + Vector2(6.2, -8.8),
		chest + Vector2(6.6, -2.4),
		chest + Vector2(-4.6, -1.6),
	]), collar)
	_poly(ci, PackedVector2Array([
		chest + Vector2(-8.4, 5.6),
		chest + Vector2(9.4, 4.8),
		chest + Vector2(9.8, 8.8),
		chest + Vector2(-7.8, 9.4),
	]), red)


static func _school_buttons(ci: CanvasItem, chest: Vector2, gold: Color) -> void:
	_ellipse(ci, chest + Vector2(-0.4, 7.2), 1.9, 1.45, gold)
	_ellipse(ci, chest + Vector2(2.4, -2.4), 1.55, 1.55, gold)
	_ellipse(ci, chest + Vector2(2.6, 1.8), 1.55, 1.55, gold)


static func _school_rod(ci: CanvasItem, a: Vector2, b: Vector2, radius: float, color: Color) -> void:
	var delta: Vector2 = b - a
	var span: float = delta.length()
	if span < 0.8:
		_ellipse(ci, a, radius, radius, color)
		return
	var n: Vector2 = delta / span
	var side: Vector2 = Vector2(-n.y, n.x) * radius
	_poly(ci, PackedVector2Array([a + side, b + side, b - side, a - side]), color)
	_ellipse(ci, a, radius, radius, color)
	_ellipse(ci, b, radius, radius, color)




static func _paint_night(ci: CanvasItem, chest: Vector2, rear: Vector2, front: Vector2, tip: Vector2, step: float, ground: float, phase: String, beat: int, t: float, cycle: String, flash: float) -> void:
	# Long open black coat. The hood, sword, and bow stay the New skin drawing.
	var wash := 0.0
	if flash > 0.0:
		wash = clampf(flash * 4.0, 0.0, 0.72)
	var ink := Color("1a1c24").lerp(Color.WHITE, wash)
	var lining := Color("9c2430").lerp(Color.WHITE, wash)
	var gold := Color("d6ad44").lerp(Color.WHITE, wash)
	var pants := Color("12141c").lerp(Color.WHITE, wash)
	var wrap := Color("f4f1ea").lerp(Color.WHITE, wash)
	var cream := Color("f6f1e6").lerp(Color.WHITE, wash)
	var shade := Color("e4d8c4").lerp(Color.WHITE, wash)
	var red := Color("d23b32").lerp(Color.WHITE, wash)
	var steel := Color("d8dee6").lerp(Color.WHITE, wash)
	var fit := Color("e2b034").lerp(Color.WHITE, wash)
	var wood := Color("8b5a32").lerp(Color.WHITE, wash)
	var hilt := Color("1c1614").lerp(Color.WHITE, wash)
	_night_collar_back(ci, chest, ink, gold)
	var back_foot := Vector2(-5.0 - step * 11.0, ground)
	var fore_foot := Vector2(6.0 + step * 12.0, ground)
	_hero_leg(ci, chest + Vector2(-4.0, 11.0), back_foot, pants, pants, wrap)
	_hero_leg(ci, chest + Vector2(3.2, 11.0), fore_foot, pants.lightened(0.04), pants.lightened(0.04), wrap)
	_night_coat(ci, chest, ink, lining, gold)
	if cycle == "bow":
		_hero_sheath(ci, chest, hilt, red, fit)
	_hero_hood(ci, chest + Vector2(2.0, -17.2), cream, shade, red, hilt, phase)
	_night_collar_front(ci, chest, ink, gold)
	_hero_arm(ci, chest + Vector2(-3.5, -1.0), rear, ink, ink)
	_hero_arm(ci, chest + Vector2(5.2, -4.2), front, ink.lightened(0.05), ink)
	_night_clasp(ci, chest, gold)
	_night_wraps(ci, back_foot, wrap)
	_night_wraps(ci, fore_foot, wrap)
	if not hold_gear:
		if cycle == "bow":
			_hero_bow(ci, beat, t, front, rear, wood, red, steel, hilt)
		else:
			_hero_katana(ci, rear, tip, steel, hilt, red, fit)


static func _paint_night_sheet(ci: CanvasItem, chest: Vector2, rear: Vector2, front: Vector2, tip: Vector2, step: float, ground: float, phase: String, beat: int, t: float, cycle: String, flash: float, mount: bool, who: String, drop: float) -> void:
	# Same open coat as the hero. Head, legs, and the sheet weapon stay this ninja's New skin.
	var pal := _sheet_row(who)
	if pal.is_empty():
		return
	var wash := 0.0
	if flash > 0.0:
		wash = clampf(flash * 4.0, 0.0, 0.72)
	var ink := Color("1a1c24").lerp(Color.WHITE, wash)
	var lining := Color("9c2430").lerp(Color.WHITE, wash)
	var gold := Color("d6ad44").lerp(Color.WHITE, wash)
	var cloth: Color = pal["cloth"] as Color
	var trim: Color = pal["trim"] as Color
	var eye: Color = pal["eye"] as Color
	var mask: Color = pal["mask"] as Color
	var blade: Color = pal["blade"] as Color
	if wash > 0.0:
		cloth = cloth.lerp(Color.WHITE, wash)
		trim = trim.lerp(Color.WHITE, wash)
		eye = eye.lerp(Color.WHITE, wash)
		blade = blade.lerp(Color.WHITE, wash)
	if mount:
		_part_horse(ci, trim, step, drop)
	_night_collar_back(ci, chest, ink, gold)
	if who == "archer":
		_part_quiver(ci, chest, trim)
	var pants := cloth.darkened(0.28)
	if cloth.get_luminance() > 0.55:
		pants = Color("2c261e")
	var wraps := 1
	if who == "heal":
		wraps = 2
	var back_hip := chest + Vector2(-4.0, 11.0)
	var back_foot := Vector2(-5.0 - step * 11.0, ground)
	var fore_hip := chest + Vector2(3.0, 11.0)
	var fore_foot := Vector2(6.0 + step * 12.0, ground)
	if mount:
		back_hip = chest + Vector2(-4.0, 9.0)
		back_foot = chest + Vector2(-5.0 - step * 3.0, 17.0)
		fore_hip = chest + Vector2(3.0, 9.0)
		fore_foot = chest + Vector2(7.0 + step * 3.0, 17.0)
	_part_leg(ci, back_hip, back_foot, pants, trim, wraps)
	_part_leg(ci, fore_hip, fore_foot, pants.lightened(0.06), trim, wraps)
	_night_coat(ci, chest, ink, lining, gold)
	if who == "shield":
		_part_hip_sword(ci, chest, trim)
	_part_hood(ci, chest + Vector2(1.6, -16.0), cloth, trim, eye, mask, phase, who)
	_night_collar_front(ci, chest, ink, gold)
	_hero_arm(ci, chest + Vector2(-3.5, -1.0), rear, ink, ink)
	_hero_arm(ci, chest + Vector2(5.2, -4.2), front, ink.lightened(0.05), ink)
	_night_clasp(ci, chest, gold)
	_part_weapon(ci, cycle, phase, beat, t, chest, rear, front, tip, ground, trim, cloth, blade)


static func _night_coat(ci: CanvasItem, chest: Vector2, ink: Color, lining: Color, gold: Color) -> void:
	# Open past the school jacket. The hem stops above the ankles so the dark trousers show.
	_poly(ci, PackedVector2Array([
		chest + Vector2(-5.6, -0.4),
		chest + Vector2(5.8, -1.2),
		chest + Vector2(6.2, 11.4),
		chest + Vector2(-5.4, 10.6),
	]), lining)
	_poly(ci, PackedVector2Array([
		chest + Vector2(-11.4, -5.2),
		chest + Vector2(-3.8, -3.2),
		chest + Vector2(-3.4, 9.2),
		chest + Vector2(-13.0, 8.4),
	]), ink.darkened(0.16))
	_poly(ci, PackedVector2Array([
		chest + Vector2(4.6, -4.2),
		chest + Vector2(11.6, -5.8),
		chest + Vector2(12.8, 9.6),
		chest + Vector2(5.0, 10.6),
	]), ink)
	_poly(ci, PackedVector2Array([
		chest + Vector2(-10.6, -6.6),
		chest + Vector2(10.2, -7.6),
		chest + Vector2(8.6, -1.6),
		chest + Vector2(-8.8, -0.8),
	]), ink)
	_line(ci, chest + Vector2(-3.6, -0.8), chest + Vector2(-3.2, 9.0), gold, 1.4)
	_line(ci, chest + Vector2(4.4, -1.0), chest + Vector2(4.8, 10.4), gold, 1.4)
	_line(ci, chest + Vector2(-12.6, 8.2), chest + Vector2(-3.6, 9.0), gold, 1.4)
	_line(ci, chest + Vector2(5.2, 10.4), chest + Vector2(12.4, 9.4), gold, 1.4)
	_line(ci, chest + Vector2(-5.0, 10.4), chest + Vector2(5.8, 11.2), gold, 1.3)


static func _night_clasp(ci: CanvasItem, chest: Vector2, gold: Color) -> void:
	var at := chest + Vector2(1.0, -2.6)
	_ellipse(ci, at, 2.7, 2.1, gold.darkened(0.2))
	_ellipse(ci, at + Vector2(-0.3, -0.35), 1.7, 1.25, gold)
	_dot(ci, at + Vector2(-0.7, -0.7), 0.55, gold.lightened(0.35))


static func _night_collar_back(ci: CanvasItem, chest: Vector2, ink: Color, gold: Color) -> void:
	_poly(ci, PackedVector2Array([
		chest + Vector2(-8.6, -14.2),
		chest + Vector2(-1.8, -15.0),
		chest + Vector2(-1.0, -5.4),
		chest + Vector2(-8.0, -4.6),
	]), ink)
	_line(ci, chest + Vector2(-8.4, -13.6), chest + Vector2(-7.8, -5.0), gold, 1.7)


static func _night_collar_front(ci: CanvasItem, chest: Vector2, ink: Color, gold: Color) -> void:
	_poly(ci, PackedVector2Array([
		chest + Vector2(-0.8, -12.2),
		chest + Vector2(6.6, -12.8),
		chest + Vector2(6.0, -4.2),
		chest + Vector2(-0.2, -3.6),
	]), ink)
	_line(ci, chest + Vector2(-0.4, -11.6), chest + Vector2(6.2, -12.2), gold, 1.8)
	_line(ci, chest + Vector2(6.4, -12.2), chest + Vector2(5.8, -4.4), gold, 1.5)


static func _night_wraps(ci: CanvasItem, foot: Vector2, wrap: Color) -> void:
	var ankle := foot + Vector2(0.6, -3.4)
	_line(ci, ankle + Vector2(-2.6, 0.4), ankle + Vector2(2.8, 0.0), wrap, 2.2)
	_line(ci, ankle + Vector2(-2.4, -1.0), ankle + Vector2(2.6, -1.2), wrap, 1.7)


static func _paint_hero(ci: CanvasItem, chest: Vector2, rear: Vector2, front: Vector2, tip: Vector2, step: float, ground: float, phase: String, beat: int, t: float, cycle: String, snap: float, flash: float) -> void:
	var wash := 0.0
	if flash > 0.0:
		wash = clampf(flash * 4.0, 0.0, 0.72)
	var cream := Color("f6f1e6").lerp(Color.WHITE, wash)
	var shade := Color("e4d8c4").lerp(Color.WHITE, wash)
	var red := Color("d23b32").lerp(Color.WHITE, wash)
	var red_dark := Color("a32e28").lerp(Color.WHITE, wash)
	var ink := Color("1c1614").lerp(Color.WHITE, wash)
	var steel := Color("d8dee6").lerp(Color.WHITE, wash)
	var gold := Color("e2b034").lerp(Color.WHITE, wash)
	var wood := Color("8b5a32").lerp(Color.WHITE, wash)
	_hero_scarf(ci, chest, snap, red, red_dark, false)
	if cycle == "bow":
		_hero_sheath(ci, chest, ink, red, gold)
	_hero_leg(ci, chest + Vector2(-4.0, 11.0), Vector2(-5.0 - step * 11.0, ground), ink, red)
	_hero_torso(ci, chest, cream, shade, red, red_dark)
	_hero_leg(ci, chest + Vector2(3.2, 11.0), Vector2(6.0 + step * 12.0, ground), ink.lightened(0.04), red)
	_hero_hood(ci, chest + Vector2(2.0, -17.2), cream, shade, red, ink, phase)
	_hero_scarf(ci, chest, snap, red, red_dark, true)
	_hero_arm(ci, chest + Vector2(-3.5, -1.0), rear, ink, red)
	_hero_arm(ci, chest + Vector2(5.2, -4.2), front, ink.lightened(0.05), red)
	if not hold_gear:
		if cycle == "bow":
			_hero_bow(ci, beat, t, front, rear, wood, red, steel, ink)
		else:
			_hero_katana(ci, rear, tip, steel, ink, red, gold)


static func _hero_hood(ci: CanvasItem, at: Vector2, cream: Color, shade: Color, red: Color, ink: Color, phase: String) -> void:
	_ellipse(ci, at + Vector2(-3.6, 2.6), 10.2, 11.0, shade.darkened(0.08))
	_ellipse(ci, at + Vector2(1.8, 0.8), 8.8, 9.6, cream)
	_ellipse(ci, at + Vector2(4.4, -2.4), 4.0, 4.8, cream.lightened(0.08))
	_poly(ci, PackedVector2Array([
		at + Vector2(0.6, -7.4),
		at + Vector2(4.2, -12.4),
		at + Vector2(8.0, -5.0),
	]), cream)
	_line(ci, at + Vector2(1.6, -9.6), at + Vector2(6.2, -6.0), red, 2.2)
	_poly(ci, PackedVector2Array([
		at + Vector2(0.2, -4.6),
		at + Vector2(3.0, -6.2),
		at + Vector2(8.6, -1.2),
		at + Vector2(8.8, 4.4),
		at + Vector2(5.4, 5.6),
		at + Vector2(1.6, 0.8),
	]), red)
	_ellipse(ci, at + Vector2(5.0, 2.0), 4.4, 3.4, ink)
	if phase == "hurt" or phase == "fall":
		_line(ci, at + Vector2(2.8, 0.2), at + Vector2(7.0, 1.0), Color("f4f4f0"), 1.6)
		return
	_line(ci, at + Vector2(3.2, -0.6), at + Vector2(6.8, 0.4), red, 2.4)
	_dot(ci, at + Vector2(5.6, -0.2), 0.7, ink)


static func _hero_torso(ci: CanvasItem, chest: Vector2, cream: Color, shade: Color, red: Color, red_dark: Color) -> void:
	_poly(ci, PackedVector2Array([
		chest + Vector2(-8.6, -6.0),
		chest + Vector2(6.4, -5.0),
		chest + Vector2(7.2, 10.0),
		chest + Vector2(-7.4, 11.0),
	]), shade)
	_poly(ci, PackedVector2Array([
		chest + Vector2(-7.4, -8.0),
		chest + Vector2(8.2, -6.2),
		chest + Vector2(8.8, 8.4),
		chest + Vector2(2.4, 14.2),
		chest + Vector2(-6.6, 12.2),
	]), cream)
	_poly(ci, PackedVector2Array([
		chest + Vector2(1.4, -6.6),
		chest + Vector2(7.6, -5.6),
		chest + Vector2(8.2, 7.6),
		chest + Vector2(2.8, 12.4),
	]), cream.lightened(0.06))
	_line(ci, chest + Vector2(-1.0, -7.2), chest + Vector2(7.4, 7.2), red, 1.8)
	_line(ci, chest + Vector2(-6.2, 11.6), chest + Vector2(2.6, 14.0), red, 2.4)
	_line(ci, chest + Vector2(6.6, -5.4), chest + Vector2(8.4, 8.0), red, 1.6)
	_box(ci, Rect2(chest.x - 6.4, chest.y + 4.2, 13.5, 4.2), red_dark)
	_line(ci, chest + Vector2(-5.2, 4.8), chest + Vector2(6.0, 4.8), red.lightened(0.16), 1.2)
	_poly(ci, PackedVector2Array([
		chest + Vector2(1.6, 8.2),
		chest + Vector2(4.2, 8.2),
		chest + Vector2(2.9, 13.6),
	]), red)
	var mark := chest + Vector2(3.4, 7.6)
	_line(ci, mark + Vector2(-1.2, -2.2), mark + Vector2(1.6, -0.6), red, 1.7)
	_line(ci, mark + Vector2(1.6, -0.6), mark + Vector2(-0.8, 1.0), red, 1.7)
	_line(ci, mark + Vector2(-0.8, 1.0), mark + Vector2(1.8, 2.6), red, 1.7)


static func _hero_scarf(ci: CanvasItem, chest: Vector2, snap: float, red: Color, red_dark: Color, knot: bool) -> void:
	var neck := chest + Vector2(1.0, -8.4)
	if knot:
		_ellipse(ci, neck, 6.2, 2.8, red)
		_ellipse(ci, neck + Vector2(1.4, 0.5), 2.6, 1.4, red_dark)
		return
	var end := chest + Vector2(-18.0, 2.0)
	var flap := end + Vector2(-2.0, 10.0)
	var lower := end + Vector2(3.0, 8.0)
	if snap > 12.0:
		end = chest + Vector2(14.0 + snap * 0.22, 1.0)
		flap = end + Vector2(6.0, 9.0)
		lower = end + Vector2(2.0, 7.0)
	_line(ci, neck, end, red_dark, 6.4)
	_line(ci, neck + Vector2(0.0, -1.2), end + Vector2(0.0, -2.0), red, 3.6)
	_line(ci, end, flap, red, 4.4)
	_line(ci, end + Vector2(1.0, 1.0), lower, red_dark, 3.6)


static func _hero_leg(ci: CanvasItem, hip: Vector2, foot: Vector2, ink: Color, red: Color, band: Color = Color(0, 0, 0, 0)) -> void:
	var knee := (hip + foot) * 0.5 + Vector2(-2.0, -1.6)
	var bend := clampf(hip.distance_to(foot), 8.0, 24.0)
	knee.y -= maxf(0.0, 16.0 - bend)
	var ankle := foot + Vector2(0.6, -4.0)
	var ankle_color := red
	if band.a > 0.0:
		ankle_color = band
	_line(ci, hip, knee, ink, 4.8)
	_ellipse(ci, knee, 2.2, 1.9, ink.lightened(0.08))
	_line(ci, knee, ankle, ink.lightened(0.04), 4.0)
	_line(ci, hip + Vector2(1.0, 1.0), knee, red, 1.3)
	_ellipse(ci, foot + Vector2(1.8, -1.6), 5.2, 3.0, ink)
	_ellipse(ci, foot + Vector2(2.6, 0.8), 5.6, 1.7, Color("12100e"))
	_line(ci, ankle + Vector2(-2.4, 0.6), ankle + Vector2(3.0, 0.0), ankle_color, 1.9)


static func _hero_arm(ci: CanvasItem, shoulder: Vector2, hand: Vector2, ink: Color, red: Color) -> void:
	var delta := hand - shoulder
	var mid := (shoulder + hand) * 0.5
	var elbow := mid + Vector2(-2.0, 3.0)
	if delta.length() > 3.0:
		var perp := Vector2(-delta.y, delta.x).normalized()
		if perp.y < 0.0:
			perp = -perp
		if perp.x > 0.15:
			perp = -perp
		elbow = mid + perp * clampf(delta.length() * 0.16, 2.4, 6.0)
	_line(ci, shoulder, elbow, ink, 3.8)
	_ellipse(ci, elbow, 2.0, 1.7, ink.lightened(0.08))
	_line(ci, elbow, hand, ink.lightened(0.05), 3.2)
	var wrist := hand.lerp(elbow, 0.24)
	_line(ci, wrist + Vector2(-1.8, 1.2), wrist + Vector2(2.0, -0.8), red, 1.8)
	_ellipse(ci, hand, 2.6, 2.2, ink)
	_ellipse(ci, hand + Vector2(0.8, -0.5), 1.0, 0.8, ink.lightened(0.18))


static func _hero_sheath(ci: CanvasItem, chest: Vector2, ink: Color, red: Color, gold: Color) -> void:
	var top := chest + Vector2(-7.0, -1.0)
	var bot := chest + Vector2(-2.0, 14.0)
	_line(ci, top, bot, ink, 3.4)
	_line(ci, top + Vector2(0.8, 0.4), bot, Color("3a342c"), 1.2)
	_dot(ci, top, 2.0, gold)
	_line(ci, top + Vector2(-0.4, 2.4), top + Vector2(1.2, 4.6), red, 1.6)


static func _hero_katana(ci: CanvasItem, hand: Vector2, tip: Vector2, steel: Color, ink: Color, red: Color, gold: Color) -> void:
	var dir := tip - hand
	if dir.length() < 1.0:
		return
	var n := dir.normalized()
	var side := Vector2(-n.y, n.x)
	if side.y > 0.0:
		side = -side
	var mid := hand.lerp(tip, 0.5) + side * 3.2
	var pommel := hand - n * 7.0
	_line(ci, pommel, hand, ink, 3.2)
	_line(ci, pommel + n * 1.8, hand - n * 2.2, red, 2.2)
	_line(ci, pommel + n * 3.4, pommel + n * 4.6, red, 2.0)
	_dot(ci, pommel, 2.0, gold)
	_ellipse(ci, hand, 2.3, 1.6, ink)
	_line(ci, hand + Vector2(-n.y, n.x) * 4.6, hand - Vector2(-n.y, n.x) * 4.6, ink, 2.6)
	_line(ci, hand, mid, steel.darkened(0.22), 4.0)
	_line(ci, mid, tip, steel, 3.2)
	_line(ci, hand + side * 1.3, mid + side * 0.8, steel.lightened(0.28), 1.4)
	_line(ci, mid + side * 0.8, tip, Color("f7f7f4"), 1.15)
	_dot(ci, tip, 1.2, steel.lightened(0.35))
	_dot(ci, hand + n * 1.4, 1.1, red)


static func _hero_bow(ci: CanvasItem, beat: int, t: float, front: Vector2, rear: Vector2, wood: Color, red: Color, steel: Color, ink: Color) -> void:
	_arc(ci, front + Vector2(-0.8, 0.0), 15.0, -1.25, 1.25, 16, wood.darkened(0.28), 4.0)
	_arc(ci, front, 14.4, -1.2, 1.2, 16, wood, 2.6)
	var top := front + Vector2(1.2, -14.4)
	var bot := front + Vector2(1.2, 14.4)
	_dot(ci, top, 2.0, red)
	_dot(ci, bot, 2.0, red)
	_ellipse(ci, front, 2.2, 2.6, red)
	var released := beat >= 3
	var string_at := front + Vector2(-2.0, 0.0)
	if beat >= 1 and not released:
		string_at = rear
	var cord := Color("f4efe4")
	_line(ci, top, string_at, cord, 1.2)
	_line(ci, string_at, bot, cord, 1.2)
	if released:
		var fly := front + Vector2(lerpf(8.0, 32.0, t), -1.0)
		_hero_arrow(ci, front + Vector2(4.0, 0.0), fly, steel, red, ink)
		return
	var aim := front - rear
	if aim.length() < 1.0:
		aim = Vector2(12.0, 0.0)
	aim = aim.normalized() * (13.0 if beat >= 1 else 9.0)
	var nock := rear - aim.normalized() * 3.0
	_hero_arrow(ci, nock, rear + aim, steel, red, ink)


static func _hero_arrow(ci: CanvasItem, nock: Vector2, head: Vector2, steel: Color, red: Color, ink: Color) -> void:
	var dir := head - nock
	if dir.length() < 1.0:
		return
	var n := dir.normalized()
	var side := Vector2(-n.y, n.x)
	_line(ci, nock, head, Color("c8b48a"), 1.5)
	_poly(ci, PackedVector2Array([
		head - n * 6.0 + side * 2.4,
		head + n * 1.6,
		head - n * 6.0 - side * 2.4,
	]), steel)
	_poly(ci, PackedVector2Array([
		nock,
		nock + n * 4.0 + side * 2.2,
		nock + n * 2.4,
	]), red)
	_poly(ci, PackedVector2Array([
		nock,
		nock + n * 4.0 - side * 2.2,
		nock + n * 2.4,
	]), red.darkened(0.08))
	_dot(ci, nock, 1.0, ink)


# Paint-local sword segment and body points for the enhancement overlay.
# Same chest, hands, and blade the current skin already draws.
static func blaze_rig(look: Dictionary, pose: Dictionary) -> Dictionary:
	var phase: String = str(pose.get("phase", "idle"))
	var along: float = float(pose.get("t", 0.0))
	var clock: float = float(pose.get("clock", 0.0))
	var beat: int = int(pose.get("beat", 0))
	var weapon: String = str(pose.get("tool", look.get("weapon", "katana")))
	var paint: String = str(look.get("paint", "hero"))
	var cycle: String = _cycle_id(paint, weapon)
	var motion: Dictionary = _motion(phase, along, clock, cycle, beat, "")
	var lean: float = float(motion["lean"])
	var squat: float = float(motion["squat"])
	var step: float = float(motion["step"])
	var breath: float = float(motion["breath"])
	var rise: float = float(motion["rise"])
	var rear_off: Vector2 = motion["rear"]
	var front_off: Vector2 = motion["front"]
	var tip_off: Vector2 = motion["tip"]
	var mount: bool = bool(look.get("mount", false))
	var lift: float = -2.0
	if mount:
		lift = -18.0
	var drop: float = squat + rise
	var ground: float = 18.0 + rise * 0.35
	var chest: Vector2 = Vector2(lean + 1.0, lift + drop - breath)
	var rear: Vector2 = chest + rear_off
	var front: Vector2 = chest + front_off
	var tip: Vector2 = chest + tip_off
	var sheet: bool = bool(look.get("sheet", false))
	var hand: Vector2 = rear
	var blade_tip: Vector2 = tip
	var drawn: bool = cycle != "bow" and cycle != "crossbow"
	if not drawn:
		hand = chest + Vector2(-7.0, -1.0)
		blade_tip = chest + Vector2(-2.0, 14.0)
	elif blade_tip.distance_to(hand) > 1.0:
		var along_blade: Vector2 = (blade_tip - hand).normalized()
		hand = hand - along_blade * 4.0
	return {
		"hand": hand,
		"tip": blade_tip,
		"body": _blaze_body(chest, rear, front, step, ground, sheet),
	}


static func _blaze_body(chest: Vector2, rear: Vector2, front: Vector2, step: float, ground: float, sheet: bool) -> PackedVector2Array:
	var head: Vector2 = chest + Vector2(1.6, -16.0)
	var torso: Vector2 = chest + Vector2(0.4, 1.0)
	var shoulder_r: Vector2 = chest + Vector2(-4.0, -1.0)
	var shoulder_f: Vector2 = chest + Vector2(5.0, -4.0)
	var hip_r: Vector2 = chest + Vector2(-3.5, 11.0)
	var hip_f: Vector2 = chest + Vector2(3.0, 11.0)
	if sheet:
		head = chest + Vector2(2.0, -17.2)
		torso = chest + Vector2(1.0, 2.0)
		shoulder_r = chest + Vector2(-3.5, -1.0)
		shoulder_f = chest + Vector2(5.2, -4.2)
		hip_r = chest + Vector2(-4.0, 11.0)
		hip_f = chest + Vector2(3.2, 11.0)
	var foot_r: Vector2 = Vector2(-5.0 - step * 11.0, ground)
	var foot_f: Vector2 = Vector2(6.0 + step * 12.0, ground)
	var pts: PackedVector2Array = PackedVector2Array()
	pts.append(head)
	pts.append(torso)
	pts.append(shoulder_r.lerp(rear, 0.62))
	pts.append(shoulder_f.lerp(front, 0.62))
	pts.append(hip_r.lerp(foot_r, 0.55))
	pts.append(hip_f.lerp(foot_f, 0.55))
	return pts


static func paint_local(ci: CanvasItem, look: Dictionary, pose: Dictionary) -> void:
	paints += 1
	var phase := str(pose.get("phase", "idle"))
	var t := float(pose.get("t", 0.0))
	var clock := float(pose.get("clock", 0.0))
	var flash := float(pose.get("flash", 0.0))
	var beat := int(pose.get("beat", 0))
	var skin: Color = look["skin"]
	var cloth: Color = look["cloth"]
	var trim: Color = look["trim"]
	if flash > 0.0:
		var wash := clampf(flash * 4.0, 0.0, 0.72)
		skin = skin.lerp(Color.WHITE, wash)
		cloth = cloth.lerp(Color.WHITE, wash)
		trim = trim.lerp(Color.WHITE, wash)
	var beast := str(look.get("paint", ""))
	var person := _people_tex(beast)
	# These five keep the latest painted sheets even when a recolor is worn.
	# A school coat or a night coat still replaces the picture.
	var painted_person: bool = beast == "berserker" or beast == "horse" or beast == "suicide" or beast == "heal" or beast == "level"
	if person != null and str(look.get("dress", "")) == "" and (not bool(look.get("sheet", false)) or painted_person):
		_tilt = 0.0
		_ellipse(ci, Vector2(0.0, 22.0), 16.0, 4.0, Color(0, 0, 0, 0.28))
		_paint_people(ci, beast, pose)
		_tilt = 0.0
		return
	if _is_beast(beast):
		_paint_beast(ci, beast, phase, beat, t, clock, pose)
		return
	if _is_court(beast):
		_paint_court(ci, beast, phase, beat, t, clock, pose)
		return
	var weapon := str(pose.get("tool", look["weapon"]))
	var paint := str(look.get("paint", ""))
	var faction := str(look.get("faction", "ninja"))
	var cycle := _cycle_id(paint, weapon)
	var motion := _motion(phase, t, clock, cycle, beat, str(pose.get("tale", "")))
	var lean := float(motion["lean"])
	var squat := float(motion["squat"])
	var step := float(motion["step"])
	var breath := float(motion["breath"])
	var rise := float(motion["rise"])
	var rear_off: Vector2 = motion["rear"]
	var front_off: Vector2 = motion["front"]
	var tip_off: Vector2 = motion["tip"]
	var mount: bool = look["mount"]
	var lift := -18.0 if mount else -2.0
	var drop := squat + rise
	var ground := 18.0 + rise * 0.35
	var chest := Vector2(lean + 1.0, lift + drop - breath)
	var rear := chest + rear_off
	var front := chest + front_off
	var tip := chest + tip_off
	_tilt = 0.0
	var worn := str(look.get("dress", ""))
	var fancy := _fancy_dress(worn)
	hold_gear = _holding(look)
	var painted_hero := paint == "hero" and not bool(look.get("sheet", false)) and weapon != "bow" and fancy
	var uses_hero_art := paint == "hero" and worn == ""
	if not painted_hero and not uses_hero_art:
		_ellipse(ci, Vector2(lean * 0.2, 22.0), 16.0 + absf(step) * 3.0, 4.2, Color(0, 0, 0, 0.32))
		if phase == "act" and beat == contact_beat(weapon) and t > 0.4:
			_ellipse(ci, Vector2(10.0 + t * 12.0, 21.0), 8.0, 2.4, Color(1, 0.94, 0.82, 0.32 * (1.0 - t)))
	_tilt = float(motion["tilt"])
	if hold_gear and not painted_hero and not uses_hero_art:
		_show_stowed(ci, look, chest)
	if mount and not bool(look.get("sheet", false)) and worn != "night":
		_horse(ci, cloth, trim, step, drop)
	var snap := 0.0
	if phase == "act":
		snap = tip.x - chest.x
	if paint == "hero" and worn == "" and not bool(look.get("sheet", false)):
		# Nothing is an action sheet, the same way the school uniform is.
		_tilt = 0.0
		_ellipse(ci, Vector2(0.0, 22.0), 14.0, 3.6, Color(0, 0, 0, 0.28))
		var plain_item := _seat_item(look, "hand")
		var plain_family := str(plain_item.get("family", ""))
		if phase == "act" and (plain_family == "sword" or plain_family == "bow" or plain_family == "wand"):
			var plain_u := (float(beat) + t) / 4.0
			var plain_swing := int(fmod(clock, 6.6) / 2.2)
			var plain_cell := action_cell(plain_u, plain_family, plain_swing)
			_paint_sheet_cell(ci, PLAIN_ACT, plain_cell, action_grip("plain", plain_cell.x, plain_cell.y), plain_item)
		else:
			var plain_col := 0
			if phase == "march":
				var plain_stride := fposmod(clock * 8.0, TAU) / TAU
				plain_col = clampi(int(plain_stride * 4.0), 0, 3)
			_paint_sheet_cell(ci, PLAIN_MOVE, Vector2i(plain_col, 0), plain_move_grip(plain_col), plain_item)
		_tilt = 0.0
		return
	if paint == "hero" and worn == "night":
		# The night coat is the painted boy from the portrait: one row per action.
		_tilt = 0.0
		_ellipse(ci, Vector2(0.0, 22.0), 14.0, 3.6, Color(0, 0, 0, 0.28))
		var night_item := _seat_item(look, "hand")
		var night_family := str(night_item.get("family", ""))
		var night_u := 0.0
		var night_swing := 0
		if phase == "act":
			night_u = (float(beat) + t) / 4.0
			night_swing = int(fmod(clock, 11.0) / 2.2)
		_paint_night_coat(ci, phase, clock, night_u, night_family, night_swing, night_item)
		_tilt = 0.0
		return
	if paint == "hero" and worn == "school":
		# The gakuran is an action sheet. The paper doll draws the weapon.
		_tilt = 0.0
		_ellipse(ci, Vector2(0.0, 22.0), 14.0, 3.6, Color(0, 0, 0, 0.28))
		var school_item := _seat_item(look, "hand")
		var school_family := str(school_item.get("family", ""))
		if phase == "act" and (school_family == "sword" or school_family == "bow" or school_family == "wand"):
			var school_u := (float(beat) + t) / 4.0
			var school_swing := int(fmod(clock, 6.6) / 2.2)
			var school_cell := action_cell(school_u, school_family, school_swing)
			_paint_sheet_cell(ci, SCHOOL_ACT, school_cell, action_grip("school", school_cell.x, school_cell.y), school_item)
		else:
			var school_col := 0
			if phase == "march":
				var school_stride := fposmod(clock * 8.0, TAU) / TAU
				school_col = clampi(int(school_stride * 4.0), 0, 3)
			_paint_sheet_cell(ci, SCHOOL_MOVE, Vector2i(school_col, 0), school_move_grip(school_col), school_item)
		_tilt = 0.0
		return
	if paint == "hero" and (worn == "" or worn == "school" or worn == "night"):
		# The new skin keeps its drawings, and its strikes use the action sheet.
		_tilt = 0.0
		_ellipse(ci, Vector2(0.0, 22.0), 14.0, 3.6, Color(0, 0, 0, 0.28))
		var outfit := "plain"
		if worn == "school":
			outfit = "school"
		elif worn == "night":
			outfit = "night"
		elif bool(look.get("sheet", false)):
			outfit = "sheet"
		var sheet_item := _seat_item(look, "hand")
		var sheet_family := str(sheet_item.get("family", ""))
		if outfit == "sheet" and phase == "act" and (sheet_family == "sword" or sheet_family == "bow" or sheet_family == "wand"):
			var sheet_u := (float(beat) + t) / 4.0
			var sheet_swing := int(fmod(clock, 6.6) / 2.2)
			var sheet_cell := action_cell(sheet_u, sheet_family, sheet_swing)
			_paint_sheet_cell(ci, SHEET_ACT, sheet_cell, action_grip("sheet", sheet_cell.x, sheet_cell.y), sheet_item)
			_tilt = 0.0
			return
		var slot := _sword_slot(pose, phase, beat, clock)
		var hand_item := _seat_item(look, "hand")
		if str(hand_item.get("family", "")) == "bow":
			slot = _bow_hand_slot(slot)
		# The fire sword is drawn into the frame, the same way as the new skin.
		# Every other weapon is the painted weapon art on the bare body.
		var baked_sword: bool = str(hand_item.get("family", "")) == "sword" and str(hand_item.get("element", "")) == "fire"
		if hand_item.is_empty() or baked_sword:
			_paint_hero_cloth(ci, slot, outfit, false)
		else:
			_paint_hero_cloth(ci, slot, outfit, true)
			_paint_hero_weapon(ci, slot, hand_item, outfit)
		_tilt = 0.0
		return
	if worn == "night":
		_paint_night_sheet(ci, chest, rear, front, tip, step, ground, phase, beat, t, cycle, flash, mount, paint, drop)
		if phase == "act" and beat == contact_beat(weapon) and t > 0.35 and not _is_quiet(cycle):
			_arc(ci, front, 16.0 + t * 12.0, -1.15, 0.95, 14, Color(trim.r, trim.g, trim.b, (1.0 - t) * 0.8), 3.0)
		_tilt = 0.0
		return
	if worn == "school":
		_paint_school(ci, chest, rear, front, tip, step, ground, phase, beat, t, cycle, flash, weapon, mount, trim, paint)
		_dress_mark(ci, worn)
		_swing_ghost(ci, rear, tip, look, phase, beat)
		_show_held(ci, look, rear, front, tip)
		_tilt = 0.0
		return
	if paint == "sword" and worn == "" and not bool(look.get("sheet", false)):
		_tilt = 0.0
		_paint_ronin_art(ci, _sword_slot(pose, phase, beat, clock))
		_tilt = 0.0
		return
	if paint == "hero" and bool(look.get("sheet", false)):
		_paint_hero(ci, chest, rear, front, tip, step, ground, phase, beat, t, cycle, snap, flash)
		_dress_mark(ci, worn)
		_swing_ghost(ci, rear, tip, look, phase, beat)
		_show_held(ci, look, rear, front, tip)
		_tilt = 0.0
		return
	if cycle == "saber_navy":
		_paint_saber(ci, chest, rear, front, tip, step, ground, phase, snap)
		if phase == "act" and beat == contact_beat(weapon) and t > 0.35:
			_arc(ci, front, 18.0 + t * 14.0, -1.2, 1.0, 14, Color(0.89, 0.69, 0.2, (1.0 - t) * 0.75), 3.0)
		_tilt = 0.0
		return
	if bool(look.get("sheet", false)):
		_paint_sheet(ci, look, chest, rear, front, tip, step, ground, phase, beat, t, cycle, snap, mount, flash, drop)
		if phase == "act" and beat == contact_beat(weapon) and t > 0.35 and not _is_quiet(cycle):
			_arc(ci, front, 16.0 + t * 12.0, -1.15, 0.95, 14, Color(trim.r, trim.g, trim.b, (1.0 - t) * 0.8), 3.0)
		_tilt = 0.0
		return
	if painted_hero:
		_tilt = 0.0
		if hold_gear:
			_show_stowed(ci, look, chest)
		_ellipse(ci, Vector2(0.0, 22.0), 16.0, 4.2, Color(0.12, 0.18, 0.1, 0.28))
		_paint_hero_cloth(ci, _sword_slot(pose, phase, beat, clock), "sheet", false)
		_dress_mark(ci, worn)
		_swing_ghost(ci, rear, tip, look, phase, beat)
		_show_held(ci, look, rear, front, tip)
		_tilt = 0.0
		return
	_back(ci, chest, faction, weapon, cloth, trim, bool(look.get("pack", true)), snap)
	if not mount:
		if faction == "ninja":
			_oval_leg(ci, chest + Vector2(-3.5, 11.0), Vector2(-5.0 - step * 11.0, ground), cloth.darkened(0.28))
		else:
			_leg(ci, chest + Vector2(-3.5, 12.0), Vector2(-5.0 - step * 11.0, ground), cloth.darkened(0.34), 3.2)
	_torso(ci, chest, cloth, trim, faction)
	if not mount:
		if faction == "ninja":
			_oval_leg(ci, chest + Vector2(3.0, 11.0), Vector2(6.0 + step * 12.0, ground), cloth.darkened(0.08))
		else:
			_leg(ci, chest + Vector2(3.0, 12.0), Vector2(6.0 + step * 12.0, ground), cloth.darkened(0.08), 3.5)
	_head(ci, chest + Vector2(1.6, -16.0), skin, cloth, trim, faction, weapon, phase, str(look.get("helm", "")))
	if bool(look.get("horns", false)):
		_horns(ci, chest + Vector2(1.6, -24.0), trim)
	if bool(look.get("sash", false)):
		_line(ci, chest + Vector2(-9.0, 1.0), chest + Vector2(10.0, 3.0), Color("c44536"), 3.0)
	var sleeve := cloth.darkened(0.12)
	var rear_tone := skin if faction == "soldier" else cloth.darkened(0.05)
	_arm(ci, chest + Vector2(-4.0, -1.0), rear, rear_tone, sleeve, 2.6)
	_arm(ci, chest + Vector2(5.0, -4.0), front, skin, sleeve, 2.9)
	_dot(ci, front, 2.2, skin)
	if hold_gear and paint == "hero":
		_swing_ghost(ci, rear, tip, look, phase, beat)
		_show_held(ci, look, rear, front, tip)
	else:
		if paint == "hero":
			_swing_ghost(ci, rear, tip, look, phase, beat)
		_tool(ci, cycle, phase, beat, t, chest, rear, front, tip, ground, trim, cloth)
	if paint != "hero" and phase == "act" and beat == contact_beat(weapon) and t > 0.35 and not _is_quiet(cycle):
		var alpha := (1.0 - t) * 0.8
		_arc(ci, front, 16.0 + t * 12.0, -1.15, 0.95, 14, Color(trim.r, trim.g, trim.b, alpha), 3.0)
	if paint != "hero":
		_element_slash(ci, look, front, phase, beat, t, weapon)
	_dress_mark(ci, worn)
	_tilt = 0.0


static func _fancy_dress(dress: String) -> bool:
	return dress == "festival" or dress == "river" or dress == "gold" or dress == "moon" or dress == "eclipse"


static func _dress_ink(dress: String) -> Dictionary:
	match dress:
		"festival":
			return {"cloth": Color("c44536"), "trim": Color("e6c36a")}
		"river":
			return {"cloth": Color("2f6f9f"), "trim": Color("9fd4ff")}
		"gold":
			return {"cloth": Color("e2b034"), "trim": Color("fff1b8")}
		"moon":
			return {"cloth": Color("e8e4f2"), "trim": Color("f7f4ea")}
		"eclipse":
			return {"cloth": Color("1a1220"), "trim": Color("c9a24a")}
		_:
			return {"cloth": Color("f4efe4"), "trim": Color("c44536")}


static func paint_weapon_show(ci: CanvasItem, family: String, element: String, along: float) -> void:
	if family == "bow":
		_show_bow(ci, element, along)
	elif family == "wand":
		_show_wand(ci, element, along)
	elif family == "sword":
		_show_sword(ci, element, along)


static func _turn(point: Vector2, ang: float) -> Vector2:
	var c := cos(ang)
	var s := sin(ang)
	return Vector2(point.x * c - point.y * s, point.x * s + point.y * c)


static func _gp(point: Vector2) -> Vector2:
	if not _gear_on:
		return point
	return _around(_gear_at + _turn(point, _gear_ang) * _gear_scale)


static func _gcircle(ci: CanvasItem, at: Vector2, radius: float, ink: Color) -> void:
	var sized := radius
	if _gear_on:
		sized = radius * absf(_gear_scale)
	ci.draw_circle(_gp(at), sized, ink)


static func _holding(look: Dictionary) -> bool:
	var held: Variant = look.get("held", [])
	return held is Array and not (held as Array).is_empty()


static func _seat_item(look: Dictionary, seat: String) -> Dictionary:
	var raw: Variant = look.get("held", [])
	if not (raw is Array):
		return {}
	var held: Array = raw
	var first: Dictionary = {}
	var second: Dictionary = {}
	var tagged := false
	var seen := 0
	for item in held:
		if not (item is Dictionary):
			continue
		var row: Dictionary = item
		if str(row.get("seat", "")) == seat:
			tagged = true
			return row
		if str(row.get("seat", "")) != "":
			tagged = true
		if seen == 0:
			first = row
		elif seen == 1:
			second = row
		seen += 1
	if tagged:
		return {}
	if seat == "hand":
		return first
	if seat == "back":
		return second
	return {}


static func _show_stowed(ci: CanvasItem, look: Dictionary, chest: Vector2) -> void:
	var item := _seat_item(look, "back")
	if item.is_empty():
		return
	var shoulder := chest + Vector2(-18.0, 0.0)
	_plant_weapon(ci, item, shoulder, shoulder + Vector2(-4.0, -28.0), true)


static func _after_ink(element: String) -> Color:
	match element:
		"fire":
			return Color("ff2d22")
		"ice":
			return Color("8fd4ff")
		"lightning":
			return Color("ffe14a")
		"dark":
			return Color("c084fc")
		_:
			return Color("fff3c4")


static func _swing_ghost(ci: CanvasItem, hand: Vector2, tip: Vector2, look: Dictionary, phase: String, beat: int) -> void:
	if phase != "act":
		return
	var aim := tip - hand
	if aim.length() < 6.0:
		return
	var ink := _after_ink(str(look.get("element", "")))
	var n := aim.normalized()
	var sign := -1.0 if beat == 0 or beat == 2 else 1.0
	var side := Vector2(-n.y, n.x) * sign
	var back := tip - n * aim.length() * 0.62 + side * 7.0
	var mid := tip - n * aim.length() * 0.32 + side * 3.5
	_blade_streak(ci, tip - n * 3.0, back, Color(ink.r, ink.g, ink.b, 0.32))
	_blade_streak(ci, tip - n * 1.5, mid, Color(ink.r, ink.g, ink.b, 0.5))


static func _blade_streak(ci: CanvasItem, hand: Vector2, tip: Vector2, ink: Color) -> void:
	var span := tip - hand
	if span.length() < 1.0 or ink.a <= 0.01:
		return
	var side := Vector2(-span.y, span.x).normalized()
	ci.draw_colored_polygon(PackedVector2Array([
		hand + side * 1.5,
		hand - side * 1.5,
		tip - side * 0.4,
		tip + side * 0.4,
	]), ink)


static func paint_outward_slash(ci: CanvasItem, impact: Vector2, facing: float, step: int, life: float, ink: Color) -> void:
	if life <= 0.02:
		return
	var head: float = clampf((1.0 - life) * 5.4 + 0.16, 0.0, 1.0)
	var fade: float = clampf((life - 0.02) * 1.7, 0.0, 1.0)
	var flip: float = 1.0 if facing >= 0.0 else -1.0
	var far_pt := Vector2(-22.0, -46.0)
	var bend := Vector2(18.0, -28.0)
	var near_pt := Vector2(64.0, -8.0)
	var far_w := 2.0
	var near_w := 4.0
	if step == 1:
		far_pt = Vector2(-8.0, -74.0)
		bend = Vector2(30.0, -18.0)
		near_pt = Vector2(66.0, 18.0)
		far_w = 2.0
		near_w = 4.2
	elif step >= 2:
		far_pt = Vector2(8.0, -82.0)
		bend = Vector2(26.0, -28.0)
		near_pt = Vector2(16.0, 14.0)
		far_w = 1.8
		near_w = 3.6
	var aim := Vector2(impact.x * flip, impact.y) - Vector2(22.0, -16.0)
	if aim.length() > 20.0:
		near_pt = near_pt.lerp(aim, 0.12)
	_paint_depth_band(ci, far_pt, bend, near_pt, flip, far_w, near_w, head, fade, ink)
	if step < 2 or head < 0.85:
		return
	var tip := _depth_at(far_pt, bend, near_pt, flip, 1.0)
	var dust := Color(ink.r, ink.g, ink.b, fade * 0.9)
	ci.draw_line(tip + Vector2(-7, 2), tip + Vector2(7, 2), Color(1, 1, 1, fade * 0.9), 1.15)
	ci.draw_line(tip + Vector2(-4, 2), tip + Vector2(-8, -4), dust, 1.05)
	ci.draw_line(tip + Vector2(4, 2), tip + Vector2(8, -4), dust, 1.05)


static func _depth_at(a: Vector2, b: Vector2, c: Vector2, flip: float, t: float) -> Vector2:
	var u: float = 1.0 - t
	var p := a * u * u + b * 2.0 * u * t + c * t * t
	p.x *= flip
	return p


static func _paint_depth_band(ci: CanvasItem, a: Vector2, b: Vector2, c: Vector2, flip: float, far_w: float, near_w: float, head: float, fade: float, ink: Color) -> void:
	var steps := 16
	var prev := Vector2.ZERO
	var prev2 := Vector2.ZERO
	var prev_n := Vector2(0.0, 1.0)
	var prev_w := far_w
	var ctrl := Vector2(b.x * flip, b.y)
	var bowed := _depth_at(a, b, c, flip, 0.5)
	var outward := bowed - ctrl
	if outward.length() < 1.0:
		outward = Vector2(0.0, 1.0)
	else:
		outward = outward.normalized()
	var i := 0
	while i <= steps:
		var t: float = head * float(i) / float(steps)
		var p: Vector2 = _depth_at(a, b, c, flip, t)
		var ahead: Vector2 = _depth_at(a, b, c, flip, minf(t + 0.04, 1.0))
		var tangent := ahead - p
		if tangent.length() < 0.4:
			tangent = Vector2(flip, 0.35)
		var n := Vector2(-tangent.y, tangent.x).normalized()
		if n.dot(outward) < 0.0:
			n = -n
		var wide: float = lerpf(far_w, near_w, t)
		if i > 0:
			var alpha: float = fade * (0.55 + 0.45 * t)
			var body := Color(ink.r, ink.g, ink.b, alpha)
			ci.draw_line(prev, p, body, maxf(wide, 1.2))
			var edge := Color(1.0, 1.0, 1.0, alpha)
			ci.draw_line(prev + prev_n * 0.7, p + n * 0.7, edge, 1.35)
		prev2 = prev
		prev = p
		prev_n = n
		prev_w = wide
		i += 1
	if head < 0.2:
		return
	var fly := prev - prev2
	if fly.length() < 1.0:
		fly = Vector2(flip, 1.0)
	var dir := fly.normalized()
	ci.draw_line(prev, prev + dir * 7.0, Color(1.0, 1.0, 1.0, fade), 1.15)
	ci.draw_line(prev + dir * 4.0, prev + dir * 11.0, Color(ink.r, ink.g, ink.b, fade), 0.9)


static func paint_night_slash(ci: CanvasItem, impact: Vector2, facing: float, step: int, life: float, ink: Color) -> void:
	# One crescent for this strike. The five shapes are the combo in the
	# slash reel: a cross stab, a rising cut, a falling cut, a long
	# horizontal cut, and one spin. Nothing else is drawn on that swing.
	if life <= 0.02:
		return
	var flip := 1.0 if facing >= 0.0 else -1.0
	var head := clampf(life * 1.35, 0.16, 1.0)
	var fade := clampf(life, 0.0, 1.0)
	var hit := clampi(step, 0, 4)
	if hit == 0:
		_night_stab(ci, flip, head, fade, ink)
		return
	if hit == 4:
		_night_spin(ci, flip, head, fade, ink)
		return
	var far_pt := Vector2(10.0, 10.0)
	var bend := Vector2(70.0, -16.0)
	var near_pt := Vector2(6.0, -84.0)
	var near_w := 8.0
	if hit == 2:
		far_pt = Vector2(-6.0, -88.0)
		bend = Vector2(64.0, -20.0)
		near_pt = Vector2(28.0, 18.0)
		near_w = 8.5
	elif hit == 3:
		far_pt = Vector2(-30.0, -48.0)
		bend = Vector2(36.0, 6.0)
		near_pt = Vector2(96.0, -10.0)
		near_w = 7.5
	if impact.length() > 24.0:
		near_pt = near_pt.lerp(Vector2(impact.x * flip, impact.y), 0.1)
	_paint_depth_band(ci, far_pt, bend, near_pt, flip, 2.4, near_w, head, fade, ink)


static func _night_stab(ci: CanvasItem, flip: float, head: float, fade: float, ink: Color) -> void:
	var tail := Vector2(-6.0 * flip, -32.0)
	var tip := Vector2(58.0 * flip, -12.0)
	var at := tail.lerp(tip, head)
	var body := Color(ink.r, ink.g, ink.b, fade)
	var edge := Color(1.0, 1.0, 1.0, fade)
	ci.draw_line(tail, at, body, 4.2)
	ci.draw_line(tail, at, edge, 1.25)
	if head < 0.66:
		return
	var arm := 13.0
	ci.draw_line(Vector2(at.x - arm * flip, at.y - arm), Vector2(at.x + arm * flip, at.y + arm), body, 2.6)
	ci.draw_line(Vector2(at.x - arm * flip, at.y + arm), Vector2(at.x + arm * flip, at.y - arm), body, 2.6)
	ci.draw_line(Vector2(at.x - arm * flip, at.y - arm), Vector2(at.x + arm * flip, at.y + arm), edge, 1.05)
	ci.draw_line(Vector2(at.x - arm * flip, at.y + arm), Vector2(at.x + arm * flip, at.y - arm), edge, 1.05)


static func _night_spin(ci: CanvasItem, flip: float, head: float, fade: float, ink: Color) -> void:
	var steps := 20
	var shown := maxi(2, int(round(head * float(steps))))
	var prev := Vector2.ZERO
	var i := 0
	while i <= shown:
		var t := float(i) / float(steps)
		var ang := 0.45 - t * 4.5
		var p := Vector2(flip * (8.0 + cos(ang) * 48.0), -34.0 + sin(ang) * 46.0)
		if i > 0:
			var alpha := fade * (0.45 + 0.55 * t)
			ci.draw_line(prev, p, Color(ink.r, ink.g, ink.b, alpha), lerpf(2.2, 7.4, t))
			ci.draw_line(prev, p, Color(1.0, 1.0, 1.0, alpha), 1.3)
		prev = p
		i += 1


static func _show_held(ci: CanvasItem, look: Dictionary, rear: Vector2, front: Vector2, tip: Vector2) -> void:
	var item := _seat_item(look, "hand")
	if item.is_empty():
		return
	var family := str(item.get("family", ""))
	if family == "sword":
		_plant_weapon(ci, item, rear, tip)
	else:
		_plant_weapon(ci, item, front, front + _open_aim(family))


static func _open_aim(family: String) -> Vector2:
	if family == "bow":
		return Vector2(22.0, 2.0)
	if family == "wand":
		return Vector2(2.0, -18.0)
	return Vector2(14.0, -16.0)


static func _plant_weapon(ci: CanvasItem, item: Dictionary, hand: Vector2, tip: Vector2, stowed: bool = false, fit: float = -1.0) -> void:
	var family := str(item.get("family", "sword"))
	var element := str(item.get("element", "fire"))
	var aim := tip - hand
	if stowed:
		if family == "sword":
			aim = Vector2(-3.0, -30.0)
		elif family == "bow":
			aim = Vector2(-2.0, -28.0)
		else:
			aim = Vector2(-1.0, -30.0)
	elif family == "bow":
		aim = Vector2(22.0, 2.0)
	elif family == "wand":
		aim = Vector2(2.0, -18.0)
	elif aim.length() < 8.0:
		aim = Vector2(16.0, 12.0)
	var facing := Vector2.RIGHT
	var grip := Vector2.ZERO
	if family == "sword":
		facing = _turn(Vector2(0.0, -1.0), -0.72)
		grip = _turn(Vector2(0.0, 16.0), -0.72)
	elif family == "wand":
		facing = Vector2(0.0, -1.0)
		grip = Vector2(0.0, 16.0)
	else:
		# The painted bow is upright, and its string is the local right side.
		facing = Vector2(1.0, 0.0)
		grip = Vector2(0.0, 16.0)
	var outer := aim.angle() - facing.angle()
	var scale := 0.4 if stowed else 0.44
	if fit > 0.0:
		scale = fit
	_gear_on = true
	_gear_ang = outer
	_gear_scale = scale
	_gear_at = hand - _turn(grip, outer) * scale
	paint_weapon_show(ci, family, element, 0.12)
	_gear_on = false


static func _tri(ci: CanvasItem, a: Vector2, b: Vector2, c: Vector2, ink: Color) -> void:
	ci.draw_colored_polygon(PackedVector2Array([_gp(a), _gp(b), _gp(c)]), ink)


static func _band(ci: CanvasItem, a: Vector2, b: Vector2, half: float, ink: Color) -> void:
	var span := b - a
	if span.length() < 0.2:
		return
	var side := Vector2(-span.y, span.x).normalized() * half
	ci.draw_colored_polygon(PackedVector2Array([_gp(a + side), _gp(a - side), _gp(b - side), _gp(b + side)]), ink)


static func _gem(ci: CanvasItem, at: Vector2, radius: float, ink: Color) -> void:
	_gcircle(ci, at, radius, ink.darkened(0.18))
	_gcircle(ci, at + Vector2(-radius * 0.18, -radius * 0.18), radius * 0.62, ink)
	_gcircle(ci, at + Vector2(-radius * 0.28, -radius * 0.32), radius * 0.22, ink.lightened(0.45))


static func _blade_art(element: String) -> Texture2D:
	match element:
		"fire":
			return SWORD_FIRE
		"ice":
			return SWORD_ICE
		"lightning":
			return SWORD_LIGHTNING
		"dark":
			return SWORD_DARK
		_:
			return null


static func _blade_grip(_element: String) -> float:
	# One shared hilt. Only the blade outfit changes, so the hand
	# holds every sword at the same place.
	return 738.0


static func _wand_art(element: String) -> Texture2D:
	match element:
		"fire":
			return WAND_FIRE
		"ice":
			return WAND_ICE
		"lightning":
			return WAND_LIGHTNING
		"dark":
			return WAND_DARK
		_:
			return null


static func _bow_art(element: String) -> Texture2D:
	match element:
		"fire":
			return BOW_FIRE
		"ice":
			return BOW_ICE
		"lightning":
			return BOW_LIGHTNING
		"dark":
			return BOW_DARK
		_:
			return null


static func _wand_grip() -> float:
	# One staff. The crystal, the wings, and the ribbons change colour.
	return 559.0


static func _bow_grip() -> float:
	# One bow. The feathers and the string change colour.
	return 553.0


static func _slash_art(element: String) -> Texture2D:
	match element:
		"fire":
			return SLASH_FIRE
		"ice":
			return SLASH_ICE
		"lightning":
			return SLASH_LIGHTNING
		"dark":
			return SLASH_DARK
		_:
			return null


static func _show_painted_gear(ci: CanvasItem, tex: Texture2D, grip_y: float, ang: float, tall: float) -> void:
	var unit := tall / maxf(float(tex.get_height()), 1.0)
	var top := 16.0 - grip_y * unit
	var half := float(tex.get_width()) * unit * 0.5
	var bottom := top + tall
	var pts := PackedVector2Array([
		_gp(_turn(Vector2(-half, top), ang)),
		_gp(_turn(Vector2(half, top), ang)),
		_gp(_turn(Vector2(half, bottom), ang)),
		_gp(_turn(Vector2(-half, bottom), ang)),
	])
	var white := Color(1, 1, 1, 1)
	ci.draw_polygon(pts, PackedColorArray([white, white, white, white]), PackedVector2Array([
		Vector2(0, 0), Vector2(1, 0), Vector2(1, 1), Vector2(0, 1)
	]), tex)


static func _show_painted_sword(ci: CanvasItem, tex: Texture2D, grip_y: float, ang: float) -> void:
	var unit := 72.8 / maxf(grip_y, 1.0)
	var top := 16.0 - grip_y * unit
	var half := float(tex.get_width()) * unit * 0.5
	var bottom := top + float(tex.get_height()) * unit
	var pts := PackedVector2Array([
		_gp(_turn(Vector2(-half, top), ang)),
		_gp(_turn(Vector2(half, top), ang)),
		_gp(_turn(Vector2(half, bottom), ang)),
		_gp(_turn(Vector2(-half, bottom), ang)),
	])
	var white := Color(1, 1, 1, 1)
	ci.draw_polygon(pts, PackedColorArray([white, white, white, white]), PackedVector2Array([
		Vector2(0, 0), Vector2(1, 0), Vector2(1, 1), Vector2(0, 1)
	]), tex)


static func paint_sword_trait(ci: CanvasItem, impact: Vector2, facing: float, step: int, life: float, element: String) -> bool:
	var tex := _slash_art(element)
	if tex == null or life <= 0.02:
		return false
	var flip := 1.0 if facing >= 0.0 else -1.0
	var ang := -0.35
	if step == 1:
		ang = 0.62
	elif step >= 2:
		ang = 1.25
	var grow := 0.64 + 0.36 * clampf(life, 0.0, 1.0)
	var wide := 124.0 * grow
	if element == "lightning":
		wide *= 1.45
	var tall := wide * float(tex.get_height()) / float(tex.get_width())
	var center := impact + Vector2(16.0 * flip, -8.0)
	var right := Vector2(cos(ang) * flip, sin(ang))
	var up := Vector2(-right.y, right.x)
	var hx := right * wide * 0.5
	var hy := up * tall * 0.5
	var u0 := 0.0 if flip >= 0.0 else 1.0
	var u1 := 1.0 if flip >= 0.0 else 0.0
	var ink := Color(1, 1, 1, clampf(life, 0.0, 1.0))
	ci.draw_polygon(PackedVector2Array([
		center - hx - hy,
		center + hx - hy,
		center + hx + hy,
		center - hx + hy,
	]), PackedColorArray([ink, ink, ink, ink]), PackedVector2Array([
		Vector2(u0, 0.0), Vector2(u1, 0.0), Vector2(u1, 1.0), Vector2(u0, 1.0)
	]), tex)
	return true


static func _show_sword(ci: CanvasItem, element: String, along: float) -> void:
	var ang := -0.72
	if not _gear_on:
		ang += sin(along * TAU) * 0.2
	var art := _blade_art(element)
	if art != null:
		_show_painted_sword(ci, art, _blade_grip(element), ang)
		return
	var tip := _turn(Vector2(0.0, -36.0), ang)
	var left := _turn(Vector2(-7.2, 5.0), ang)
	var right := _turn(Vector2(7.2, 5.0), ang)
	var body := Color("f4f7fb")
	var edge := Color("9aa6b4")
	var core := Color("ffffff")
	if element == "fire":
		body = Color("ffb03a")
		edge = Color("e85a22")
		core = Color("ffe9a0")
	elif element == "ice":
		body = Color("d7f4ff")
		edge = Color("6eb6e4")
		core = Color("ffffff")
	elif element == "lightning":
		body = Color("ffe38a")
		edge = Color("e0a82e")
		core = Color("fffdf2")
	elif element == "dark":
		body = Color("2a1834")
		edge = Color("6a4588")
		core = Color("d6ff6a")
	_tri(ci, tip, left, right, edge)
	_tri(ci, tip, left.lerp(right, 0.18), left.lerp(right, 0.82), body)
	_tri(ci, _turn(Vector2(0.0, -28.0), ang), _turn(Vector2(-2.1, 4.0), ang), _turn(Vector2(2.1, 4.0), ang), core)
	_sword_hilt(ci, element, ang)


static func _sword_aura(ci: CanvasItem, element: String, along: float, ang: float, tip: Vector2, left: Vector2, right: Vector2) -> void:
	var i := 0
	while i < 3:
		var t := 0.28 + float(i) * 0.22
		var wobble := sin(along * TAU * 2.0 + float(i) * 1.4) * 2.4
		var on_right := right.lerp(tip, t)
		var on_left := left.lerp(tip, t)
		var out_right := _turn(Vector2(12.0 + wobble, -2.0), ang)
		var out_left := _turn(Vector2(-11.0 - wobble * 0.6, -1.0), ang)
		if element == "fire":
			_flame_tongue(ci, on_right, on_right + out_right, Color("ff6a1a"), Color("ffd56a"))
			if i < 2:
				_flame_tongue(ci, on_left, on_left + out_left, Color("ff7a28"), Color("ffe08a"))
		elif element == "ice":
			_crystal(ci, on_right + _turn(Vector2(8.0, 0.0), ang), 5.5 + wobble * 0.3, ang)
			if i < 2:
				_crystal(ci, on_left + _turn(Vector2(-7.0, 0.0), ang), 4.4, ang + 0.4)
		elif element == "lightning":
			_bolt_mark(ci, on_right, _turn(Vector2(1.0, -1.0), ang), ang, Color("fff3a8"))
			if i == 1:
				_bolt_mark(ci, on_left, _turn(Vector2(-1.0, -1.0), ang), ang + PI, Color("ffe38a"))
		elif element == "dark":
			_tri(ci, on_right, on_right + out_right * 0.7, on_right + _turn(Vector2(2.0, -8.0), ang), Color("6a4588"))
			if i == 0:
				_tri(ci, on_left, on_left + out_left * 0.65, on_left + _turn(Vector2(-2.0, -7.0), ang), Color("4a2868"))
		i += 1
	if element == "fire":
		var flare := _turn(Vector2(0.0, -10.0 - sin(along * TAU * 2.0) * 2.0), ang)
		_flame_tongue(ci, tip, tip + flare, Color("ff5a18"), Color("fff0a8"))
	elif element == "ice":
		_crystal(ci, tip + _turn(Vector2(0.0, -6.0), ang), 6.0, ang)
	elif element == "lightning":
		_bolt_mark(ci, tip, _turn(Vector2(0.2, -1.0), ang), ang - 0.4, Color("fff8c8"))
	elif element == "dark":
		_gcircle(ci, tip, 5.0, Color("3a2058"))
		_gcircle(ci, tip + _turn(Vector2(-1.2, 1.0), ang), 1.6, Color("d6ff6a"))


static func _flame_tongue(ci: CanvasItem, root: Vector2, peak: Vector2, outer: Color, inner: Color) -> void:
	var span := peak - root
	if span.length() < 0.2:
		return
	var side := Vector2(-span.y, span.x).normalized()
	_tri(ci, root + side * 4.2, root - side * 4.2, peak, outer)
	_tri(ci, root + side * 2.0, root - side * 2.0, root.lerp(peak, 0.72), inner)


static func _crystal(ci: CanvasItem, at: Vector2, radius: float, ang: float) -> void:
	var up := _turn(Vector2(0.0, -radius), ang)
	var right := _turn(Vector2(radius * 0.62, 0.0), ang)
	_tri(ci, at + up, at + right, at - up, Color("bfe9ff"))
	_tri(ci, at + up, at - right, at - up, Color("eef9ff"))
	_tri(ci, at + up * 0.15, at + right * 0.35, at - up * 0.2, Color("ffffff"))


static func _bolt_mark(ci: CanvasItem, at: Vector2, _dir: Vector2, ang: float, ink: Color) -> void:
	var a := at
	var b := at + _turn(Vector2(7.0, -2.0), ang)
	var c := at + _turn(Vector2(3.0, -6.0), ang)
	var d := at + _turn(Vector2(11.0, -11.0), ang)
	_tri(ci, a, b, c, ink)
	_tri(ci, b, c, d, ink.darkened(0.08))


static func _sword_hilt(ci: CanvasItem, element: String, ang: float) -> void:
	var metal := Color("8e98a4")
	var metal_dark := Color("5c6672")
	var grip := Color("8a5a32")
	var wrap := Color("5a3a22")
	var gem := Color("e23b3b")
	if element == "ice":
		gem = Color("3aa0e0")
	elif element == "lightning":
		gem = Color("f0c43a")
	elif element == "dark":
		gem = Color("b6e05a")
	_band(ci, _turn(Vector2(-18.0, 6.2), ang), _turn(Vector2(18.0, 6.2), ang), 4.2, metal_dark)
	_band(ci, _turn(Vector2(-16.0, 5.2), ang), _turn(Vector2(16.0, 5.2), ang), 2.6, metal)
	_tri(ci, _turn(Vector2(-17.0, 3.0), ang), _turn(Vector2(-17.0, 9.0), ang), _turn(Vector2(-26.0, 12.0), ang), metal)
	_tri(ci, _turn(Vector2(17.0, 3.0), ang), _turn(Vector2(17.0, 9.0), ang), _turn(Vector2(26.0, 12.0), ang), metal_dark)
	_tri(ci, _turn(Vector2(-3.2, 2.0), ang), _turn(Vector2(3.2, 2.0), ang), _turn(Vector2(0.0, -2.5), ang), metal)
	_band(ci, _turn(Vector2(0.0, 8.0), ang), _turn(Vector2(0.0, 20.0), ang), 3.4, grip)
	var band_i := 0
	while band_i < 3:
		var y := 10.5 + float(band_i) * 3.2
		_band(ci, _turn(Vector2(0.0, y), ang), _turn(Vector2(0.0, y + 1.3), ang), 3.5, wrap)
		band_i += 1
	_gcircle(ci, _turn(Vector2(0.0, 22.5), ang), 4.4, metal_dark)
	_gcircle(ci, _turn(Vector2(-0.6, 21.6), ang), 3.2, metal)
	_gem(ci, _turn(Vector2(0.0, 5.4), ang), 3.6, gem)
	_gem(ci, _turn(Vector2(0.0, 22.6), ang), 1.7, gem)


static func _bow_bend(a: Vector2, b: Vector2, c: Vector2, t: float) -> Vector2:
	var u := 1.0 - t
	return a * u * u + b * 2.0 * u * t + c * t * t


static func _bow_curve(t: float) -> Vector2:
	return _bow_bend(Vector2(-16.0, 24.0), Vector2(-42.0, -2.0), Vector2(20.0, -28.0), t)


static func _show_bow(ci: CanvasItem, element: String, along: float) -> void:
	var art := _bow_art(element)
	if art != null:
		_show_painted_gear(ci, art, _bow_grip(), 0.0, 96.0)
		return
	var gem := _gear_gem(element)
	var pts: Array[Vector2] = []
	var step := 0
	while step <= 8:
		pts.append(_bow_curve(float(step) / 8.0))
		step += 1
	var chord := pts[8] - pts[0]
	var outward := (_bow_curve(0.5) - (pts[0] + pts[8]) * 0.5).normalized()
	step = 1
	while step <= 7:
		if step >= 3 and step <= 5:
			step += 1
			continue
		var wobble := sin(along * TAU * 2.0 + float(step)) * 2.6
		_limb_mark(ci, element, pts[step] + outward * 7.0, outward, 16.0 + wobble)
		step += 1
	step = 1
	while step <= 8:
		_band(ci, pts[step - 1], pts[step], 5.2, Color("5c3a22"))
		_band(ci, pts[step - 1] - outward * 1.3, pts[step] - outward * 1.3, 2.8, Color("c4894a"))
		step += 1
	_band(ci, pts[3], pts[5], 5.6, Color("3e2616"))
	var wrap_i := 0
	while wrap_i < 3:
		var t := 0.40 + float(wrap_i) * 0.08
		var at := _bow_curve(t)
		var tangent := (_bow_curve(t + 0.04) - _bow_curve(t - 0.04)).normalized()
		var across := Vector2(-tangent.y, tangent.x)
		_band(ci, at - across * 5.4, at + across * 5.4, 1.15, Color("e2c09a"))
		wrap_i += 1
	var glow := _show_ink_flat(element)
	_band(ci, pts[0], pts[8], 1.7, glow)
	_band(ci, pts[0], pts[8], 0.55, glow.lightened(0.42))
	_bow_fitting(ci, pts[0], (pts[1] - pts[0]).normalized(), 4.4, gem, false)
	_bow_fitting(ci, pts[8], (pts[8] - pts[7]).normalized(), 4.4, gem, false)
	_bow_fitting(ci, pts[2], (pts[3] - pts[1]).normalized(), 4.2, gem, false)
	_bow_fitting(ci, pts[6], (pts[7] - pts[5]).normalized(), 4.2, gem, false)
	_bow_fitting(ci, pts[3], (pts[4] - pts[2]).normalized(), 6.4, gem, true)
	_bow_fitting(ci, pts[5], (pts[6] - pts[4]).normalized(), 6.4, gem, true)
	var inward := -outward
	var drift := sin(along * TAU) * 1.2
	var tail := pts[0].lerp(pts[8], 0.18) + inward * (11.0 + drift)
	var head := pts[0].lerp(pts[8], 0.86) + inward * (11.0 + drift)
	_show_arrow(ci, tail, head, element)


static func _bow_fitting(ci: CanvasItem, at: Vector2, tangent: Vector2, wide: float, gem: Color, with_gem: bool) -> void:
	if tangent.length() < 0.2:
		return
	var n := Vector2(-tangent.y, tangent.x)
	_tri(ci, at + tangent * wide, at + n * wide * 0.7, at - tangent * wide, Color("d5dbe3"))
	_tri(ci, at + tangent * wide, at - n * wide * 0.7, at - tangent * wide, Color("7c868f"))
	if with_gem:
		_gem(ci, at, wide * 0.34, gem)


static func _limb_mark(ci: CanvasItem, element: String, at: Vector2, outward: Vector2, reach: float) -> void:
	var peak := at + outward * reach
	if element == "fire":
		_flame_tongue(ci, at, peak, Color("ff6a1a"), Color("ffd56a"))
	elif element == "ice":
		_crystal(ci, at + outward * (reach * 0.45), reach * 0.42, outward.angle())
	elif element == "lightning":
		_bolt_mark(ci, at, outward, outward.angle(), Color("fff3a8"))
	else:
		var side := Vector2(-outward.y, outward.x)
		_tri(ci, at, peak, at + side * 4.2, Color("6a4588"))
		_tri(ci, at, at.lerp(peak, 0.35), at - side * 3.2 + outward * 5.0, Color("2a1838"))


static func _gear_gem(element: String) -> Color:
	if element == "ice":
		return Color("3aa0e0")
	if element == "lightning":
		return Color("f0c43a")
	if element == "dark":
		return Color("b6e05a")
	return Color("e23b3b")


static func _show_ink_flat(element: String) -> Color:
	match element:
		"fire":
			return Color("ff7a28")
		"ice":
			return Color("7ec8f0")
		"lightning":
			return Color("f0c84a")
		"dark":
			return Color("8a62b0")
		_:
			return Color("c8b48a")


static func _show_arrow(ci: CanvasItem, tail: Vector2, head: Vector2, element: String) -> void:
	var span := head - tail
	if span.length() < 1.0:
		return
	var n := span.normalized()
	var side := Vector2(-n.y, n.x)
	var neck := head - n * 8.0
	var gem := _shot_gem(element)
	var fletch := _show_ink_flat(element)
	_band(ci, tail + n * 7.0, neck, 2.05, Color("6b4428"))
	_band(ci, tail + n * 7.0 - side * 0.6, neck - side * 0.6, 0.8, Color("e2c09a"))
	_tri(ci, tail, tail + n * 9.0 + side * 6.4, tail + n * 11.0, fletch)
	_tri(ci, tail + n * 1.5, tail + n * 8.0 - side * 5.6, tail + n * 10.0, fletch.darkened(0.16))
	_tri(ci, tail + n * 2.0, tail + n * 7.0 + side * 3.2, tail + n * 8.5, fletch.lightened(0.2))
	_band(ci, tail + n * 7.4, tail + n * 9.2, 2.6, Color("e2b034"))
	_band(ci, neck - n * 1.8, neck + n * 1.2, 3.4, Color("8e98a4"))
	_band(ci, neck - n * 0.6, neck + n * 0.6, 2.2, Color("e7eef6"))
	var tip := head + n * 11.0
	var left := neck + side * 4.6
	var right := neck - side * 4.6
	_tri(ci, tip, left, neck - n * 1.0, gem.lightened(0.28))
	_tri(ci, tip, right, neck - n * 1.0, gem.darkened(0.08))
	_tri(ci, tip.lerp(neck, 0.22), neck + side * 1.6, neck - side * 1.2, Color("fff8e4"))


static func _shot_gem(element: String) -> Color:
	if element == "ice":
		return Color("bfe9ff")
	if element == "lightning":
		return Color("ffe38a")
	if element == "dark":
		return Color("c9a0e8")
	return Color("ff8a2a")


static func _show_wand(ci: CanvasItem, element: String, along: float) -> void:
	var art := _wand_art(element)
	if art != null:
		_show_painted_gear(ci, art, _wand_grip(), 0.0, 104.0)
		return
	var pulse := 0.92 + sin(along * TAU) * 0.08
	var gem := _gear_gem(element)
	var gold := Color("e2b034")
	var gold_lite := Color("fff1b8")
	var crown := Vector2(0.0, -6.0)
	_wand_aura(ci, element, crown + Vector2(0.0, -8.0), pulse)
	_band(ci, Vector2(0.0, 30.0), Vector2(0.0, -1.0), 3.3, Color("5c3a22"))
	_band(ci, Vector2(-0.85, 29.0), Vector2(-0.7, 0.0), 1.05, Color("c4894a"))
	var wrap_i := 0
	while wrap_i < 8:
		var y := 26.5 - float(wrap_i) * 2.9
		_band(ci, Vector2(-2.4, y + 1.5), Vector2(2.4, y - 1.35), 0.95, Color("e8c9a4"))
		wrap_i += 1
	_band(ci, Vector2(0.0, 16.6), Vector2(0.0, 18.4), 4.3, gold.darkened(0.14))
	_band(ci, Vector2(0.0, 13.6), Vector2(0.0, 15.4), 4.3, gold)
	_band(ci, Vector2(0.0, 14.0), Vector2(0.0, 15.0), 2.8, gold_lite)
	_gem(ci, Vector2(0.7, 8.2), 1.35, gold_lite)
	_band(ci, Vector2(0.0, 30.4), Vector2(0.0, 32.4), 4.2, gold)
	_band(ci, Vector2(0.0, 30.8), Vector2(0.0, 32.0), 2.6, gold_lite)
	var pommel := Vector2(0.0, 35.6)
	_tri(ci, pommel + Vector2(0.0, 4.2), pommel + Vector2(-2.6, 0.4), pommel + Vector2(0.0, -1.2), gem.lightened(0.15))
	_tri(ci, pommel + Vector2(0.0, 4.2), pommel + Vector2(2.6, 0.4), pommel + Vector2(0.0, -1.2), gem.darkened(0.12))
	_tri(ci, crown + Vector2(-3.6, 2.2), crown + Vector2(3.6, 2.2), crown + Vector2(0.0, 6.2), gold.darkened(0.16))
	_tri(ci, crown + Vector2(-4.4, 1.2), crown + Vector2(4.4, 1.2), crown + Vector2(0.0, -4.6), gold)
	_tri(ci, crown + Vector2(-1.5, 0.4), crown + Vector2(1.5, 0.4), crown + Vector2(0.0, -3.4), gold_lite)
	_tri(ci, crown + Vector2(-3.2, 0.2), crown + Vector2(-9.2, 2.4), crown + Vector2(-5.4, -6.4), gold)
	_tri(ci, crown + Vector2(-5.0, -2.2), crown + Vector2(-8.6, -1.0), crown + Vector2(-6.2, -7.2), gold_lite)
	_tri(ci, crown + Vector2(3.2, 0.2), crown + Vector2(9.2, 2.4), crown + Vector2(5.4, -6.4), gold.darkened(0.08))
	_tri(ci, crown + Vector2(5.0, -2.2), crown + Vector2(8.6, -1.0), crown + Vector2(6.2, -7.2), gold)
	var tip := crown + Vector2(0.0, -16.0 * pulse)
	var foot := crown + Vector2(0.0, 1.6)
	_tri(ci, tip, crown + Vector2(-5.4, -1.0), foot, gem.lightened(0.22))
	_tri(ci, tip, crown + Vector2(5.4, -1.0), foot, gem.darkened(0.12))
	_tri(ci, tip.lerp(foot, 0.18), crown + Vector2(-1.8, -4.0), crown + Vector2(1.2, -2.2), Color("fff6e0"))
	var mote_i := 0
	while mote_i < 6:
		var p := fposmod(along * 0.65 + float(mote_i) * 0.17, 1.0)
		var ang := float(mote_i) * TAU / 6.0 + along
		var at := crown + Vector2(0.0, -8.0) + Vector2(cos(ang), sin(ang) * 0.66) * lerpf(10.0, 22.0, p)
		_gcircle(ci, at, lerpf(1.8, 0.55, p), _show_ink_flat(element).lightened(0.2))
		mote_i += 1


static func _wand_aura(ci: CanvasItem, element: String, at: Vector2, pulse: float) -> void:
	if element == "fire":
		_flame_tongue(ci, at + Vector2(0.0, 4.0), at + Vector2(1.0, -18.0 * pulse), Color("ff6a1a"), Color("ffd56a"))
		_flame_tongue(ci, at + Vector2(-4.0, 2.0), at + Vector2(-8.0, -8.0 * pulse), Color("ff7a28"), Color("ffe08a"))
		_flame_tongue(ci, at + Vector2(5.0, 3.0), at + Vector2(9.0, -7.0 * pulse), Color("e85a22"), Color("ffb03a"))
		_flame_tongue(ci, at + Vector2(-1.0, -2.0), at + Vector2(3.0, -14.0 * pulse), Color("ff9340"), Color("fff0a8"))
	elif element == "ice":
		_crystal(ci, at + Vector2(-7.0, -2.0), 6.5, 0.4)
		_crystal(ci, at + Vector2(8.0, -1.0), 5.4, -0.5)
		_crystal(ci, at + Vector2(1.0, -14.0 * pulse), 7.0, 0.1)
	elif element == "lightning":
		_bolt_mark(ci, at + Vector2(-6.0, 2.0), Vector2(-0.2, -1.0), -0.8, Color("fff3a8"))
		_bolt_mark(ci, at + Vector2(5.0, 1.0), Vector2(0.7, -1.0), 0.4, Color("ffe38a"))
	else:
		_tri(ci, at + Vector2(-3.0, 2.0), at + Vector2(-8.0, -2.0), at + Vector2(-2.0, -12.0 * pulse), Color("6a4588"))
		_tri(ci, at + Vector2(3.0, 1.0), at + Vector2(8.0, -3.0), at + Vector2(2.0, -11.0 * pulse), Color("4a2868"))


static func _element_color(element: String) -> Color:
	match element:
		"fire":
			return Color(0.95, 0.42, 0.16, 0.9)
		"ice":
			return Color(0.62, 0.86, 1.0, 0.9)
		"lightning":
			return Color(0.98, 0.9, 0.42, 0.9)
		"dark":
			return Color(0.55, 0.32, 0.78, 0.9)
		_:
			return Color(0, 0, 0, 0)


static func _dress_mark(ci: CanvasItem, worn: String) -> void:
	if not _fancy_dress(worn):
		return
	var ink := _dress_ink(worn)
	var trim: Color = ink["trim"]
	var cloth: Color = ink["cloth"]
	match worn:
		"festival":
			_line(ci, Vector2(-14, 2), Vector2(16, 6), trim, 4.0)
			_dot(ci, Vector2(14, -8), 4.0, cloth)
			_dot(ci, Vector2(18, -2), 3.0, trim)
		"river":
			_arc(ci, Vector2(0, 8), 16.0, 0.2, 2.6, 12, trim, 3.0)
			_arc(ci, Vector2(0, 14), 18.0, 0.3, 2.5, 12, cloth, 2.0)
		"gold":
			_line(ci, Vector2(-16, 0), Vector2(16, 2), trim, 4.5)
			_line(ci, Vector2(-12, 6), Vector2(14, 8), cloth, 2.0)
		"moon":
			_arc(ci, Vector2(4, -48), 18.0, 0.0, TAU, 20, trim, 2.5)
		"eclipse":
			_arc(ci, Vector2(4, -48), 16.0, 0.0, TAU, 20, cloth, 4.0)
			_dot(ci, Vector2(12, -54), 5.0, trim)


static func _element_slash(ci: CanvasItem, look: Dictionary, front: Vector2, phase: String, beat: int, t: float, weapon: String) -> void:
	var element := str(look.get("element", ""))
	if element == "" or phase != "act" or beat != contact_beat(weapon) or t <= 0.35:
		return
	if paint_sword_trait(ci, front, 1.0, 0, (1.0 - t), element):
		return
	var tint := _element_color(element)
	if tint.a <= 0.0:
		return
	var radius := 18.0 + t * 14.0
	if int(look.get("wide", 0)) > 0:
		radius *= 2.2
	_arc(ci, front, radius, -1.2, 1.05, 16, Color(tint.r, tint.g, tint.b, (1.0 - t) * 0.9), 3.4)


static func paint_saber_front(ci: CanvasItem, navy_skin: bool = true) -> void:
	_tilt = 0.0
	var cloth := Color("1e3f8f") if navy_skin else Color("1a1216")
	var cloth_dark := Color("142c68") if navy_skin else Color("0c0a0e")
	var trim := Color("e2b034") if navy_skin else Color("c44536")
	var scarf := Color("c73636") if navy_skin else Color("c44536")
	var wrap := Color("d2c2a4") if navy_skin else Color("f0c9a0")
	var eye := Color("f0c14a") if navy_skin else Color("f0c9a0")
	var face := Color("0c1a3a") if navy_skin else Color("2a211c")
	_ellipse(ci, Vector2(0.0, 32.0), 20.0, 4.4, Color(0, 0, 0, 0.28))
	_line(ci, Vector2(-7.0, 12.0), Vector2(-8.0, 28.0), cloth_dark, 6.4)
	_line(ci, Vector2(7.0, 12.0), Vector2(8.0, 28.0), cloth, 6.4)
	_line(ci, Vector2(-13.0, 27.0), Vector2(-3.0, 29.0), trim, 2.8)
	_line(ci, Vector2(3.0, 27.0), Vector2(13.0, 29.0), trim, 2.8)
	_poly(ci, PackedVector2Array([
		Vector2(-14.0, -8.0),
		Vector2(14.0, -8.0),
		Vector2(12.0, 16.0),
		Vector2(-12.0, 16.0),
	]), cloth)
	_line(ci, Vector2(-12.0, 15.0), Vector2(12.0, 15.0), trim, 2.2)
	_line(ci, Vector2(-13.0, -6.0), Vector2(-11.0, 14.0), trim, 1.6)
	_line(ci, Vector2(13.0, -6.0), Vector2(11.0, 14.0), trim, 1.6)
	_line(ci, Vector2(0.0, -4.0), Vector2(0.0, 8.0), trim, 1.5)
	_box(ci, Rect2(-12.0, 5.0, 24.0, 5.2), scarf)
	_poly(ci, PackedVector2Array([
		Vector2(-2.4, 10.0),
		Vector2(2.4, 10.0),
		Vector2(0.0, 18.0),
	]), scarf.darkened(0.08))
	_poly(ci, PackedVector2Array([
		Vector2(-6.0, -6.0),
		Vector2(-18.0, 4.0),
		Vector2(-12.0, 16.0),
	]), scarf)
	_poly(ci, PackedVector2Array([
		Vector2(6.0, -6.0),
		Vector2(18.0, 6.0),
		Vector2(12.0, 18.0),
	]), scarf.darkened(0.08))
	_box(ci, Rect2(-10.0, -8.0, 20.0, 4.0), scarf)
	_line(ci, Vector2(-12.0, -4.0), Vector2(-20.0, 8.0), cloth_dark, 5.2)
	_line(ci, Vector2(-20.0, 8.0), Vector2(-18.0, 16.0), wrap, 4.6)
	_dot(ci, Vector2(-18.0, 17.0), 2.6, wrap)
	_saber_sword(ci, Vector2(16.0, 2.0), Vector2(18.0, -2.0), Vector2(24.0, -34.0))
	_line(ci, Vector2(12.0, -4.0), Vector2(18.0, 4.0), cloth, 5.2)
	_line(ci, Vector2(18.0, 4.0), Vector2(17.0, 10.0), wrap, 4.4)
	_dot(ci, Vector2(17.2, 11.0), 2.5, wrap)
	_ellipse(ci, Vector2(0.0, -22.0), 13.5, 14.0, cloth_dark)
	_ellipse(ci, Vector2(0.0, -21.0), 12.0, 12.6, cloth)
	_poly(ci, PackedVector2Array([
		Vector2(-5.0, -30.0),
		Vector2(0.0, -38.0),
		Vector2(5.0, -30.0),
	]), cloth)
	if navy_skin:
		_poly(ci, PackedVector2Array([
			Vector2(0.0, -33.0),
			Vector2(2.2, -30.6),
			Vector2(0.0, -28.2),
			Vector2(-2.2, -30.6),
		]), trim)
	_ellipse(ci, Vector2(0.0, -20.0), 7.2, 7.6, face)
	_dot(ci, Vector2(-3.1, -20.4), 2.35, eye)
	_dot(ci, Vector2(3.1, -20.4), 2.35, eye)
	_dot(ci, Vector2(-3.1, -20.4), 1.0, Color("1a1408"))
	_dot(ci, Vector2(3.1, -20.4), 1.0, Color("1a1408"))
	_tilt = 0.0


static func _paint_saber(ci: CanvasItem, chest: Vector2, rear: Vector2, front: Vector2, tip: Vector2, step: float, ground: float, phase: String, snap: float) -> void:
	var navy := Color("1e3f8f")
	var navy_dark := Color("142c68")
	var gold := Color("e2b034")
	var red := Color("c73636")
	var wrap := Color("d2c2a4")
	var behind := tip.x < chest.x - 4.0
	if behind:
		_saber_sword(ci, rear, front, tip)
	_saber_scarf(ci, chest, snap, red)
	var back_foot := Vector2(-5.0 - step * 11.0, ground)
	var front_foot := Vector2(6.0 + step * 12.0, ground)
	_leg(ci, chest + Vector2(-3.5, 12.0), back_foot, navy_dark, 3.6)
	_saber_tunic(ci, chest, navy, gold, red)
	_leg(ci, chest + Vector2(3.0, 12.0), front_foot, navy, 3.8)
	_line(ci, back_foot + Vector2(-3.0, -2.0), back_foot + Vector2(4.0, -1.0), gold, 2.2)
	_line(ci, front_foot + Vector2(-2.0, -2.0), front_foot + Vector2(5.0, -1.0), gold, 2.2)
	_saber_hood(ci, chest + Vector2(1.4, -16.0), navy, navy_dark, gold, phase)
	_arm(ci, chest + Vector2(-4.0, -1.0), rear, wrap, navy_dark, 3.3)
	_arm(ci, chest + Vector2(5.0, -4.0), front, wrap, navy, 3.5)
	if not behind:
		_saber_sword(ci, rear, front, tip)


static func _saber_scarf(ci: CanvasItem, chest: Vector2, snap: float, red: Color) -> void:
	var neck := chest + Vector2(0.0, -3.0)
	var end := chest + Vector2(-18.0, 9.0)
	var flap := end + Vector2(-4.0, 8.0)
	if snap > 12.0:
		end = chest + Vector2(12.0 + snap * 0.3, 5.0)
		flap = end + Vector2(5.0, 8.0)
	_poly(ci, PackedVector2Array([neck, end, flap]), red)
	_poly(ci, PackedVector2Array([
		neck,
		neck + Vector2(6.0, 3.0),
		flap,
	]), red.darkened(0.1))


static func _saber_tunic(ci: CanvasItem, chest: Vector2, navy: Color, gold: Color, red: Color) -> void:
	_poly(ci, PackedVector2Array([
		chest + Vector2(-7.0, -6.0),
		chest + Vector2(7.0, -5.0),
		chest + Vector2(8.0, 8.0),
		chest + Vector2(3.0, 14.0),
		chest + Vector2(-5.0, 12.0),
	]), navy)
	_line(ci, chest + Vector2(-5.0, 12.0), chest + Vector2(3.0, 14.0), gold, 2.0)
	_line(ci, chest + Vector2(6.0, -4.0), chest + Vector2(8.0, 8.0), gold, 1.6)
	_box(ci, Rect2(chest.x - 6.0, chest.y + 6.0, 14.0, 4.5), red)
	_poly(ci, PackedVector2Array([
		chest + Vector2(2.0, 10.0),
		chest + Vector2(5.0, 10.0),
		chest + Vector2(3.5, 16.0),
	]), red.darkened(0.08))


static func _saber_hood(ci: CanvasItem, at: Vector2, navy: Color, navy_dark: Color, gold: Color, phase: String) -> void:
	_ellipse(ci, at + Vector2(-3.0, 2.0), 8.4, 9.0, navy_dark)
	_ellipse(ci, at + Vector2(2.2, 0.4), 7.2, 8.2, navy)
	_poly(ci, PackedVector2Array([
		at + Vector2(0.5, -4.0),
		at + Vector2(3.2, -8.0),
		at + Vector2(6.0, -3.0),
	]), navy)
	_poly(ci, PackedVector2Array([
		at + Vector2(2.2, -5.2),
		at + Vector2(3.4, -6.6),
		at + Vector2(4.6, -5.0),
		at + Vector2(3.4, -4.2),
	]), gold)
	if phase == "hurt" or phase == "fall":
		_line(ci, at + Vector2(1.4, -1.2), at + Vector2(5.6, -0.2), Color("f4f4f0"), 1.3)
		return
	_dot(ci, at + Vector2(3.2, -1.0), 1.35, Color("f0c14a"))
	_dot(ci, at + Vector2(5.4, -0.7), 1.15, Color("f0c14a"))


static func _saber_sword(ci: CanvasItem, rear: Vector2, front: Vector2, tip: Vector2) -> void:
	var dir := tip - front
	if dir.length() < 1.0:
		return
	var n := dir.normalized()
	var side := Vector2(-n.y, n.x)
	var two_hands := front.distance_to(rear) < 16.0
	var grip := front
	if two_hands:
		grip = (front + rear) * 0.5
		_line(ci, rear - n * 5.0, front + n * 2.0, Color("6b4a32"), 3.4)
	else:
		_line(ci, front - n * 7.0, front + n * 2.0, Color("6b4a32"), 3.4)
	_dot(ci, grip - n * 7.0, 2.6, Color("e2b034"))
	var guard := front + n * 2.0
	_poly(ci, PackedVector2Array([
		guard + side * 8.0,
		guard + n * 5.5,
		guard - side * 8.0,
		guard - n * 4.5,
	]), Color("e2b034"))
	var base := guard + n * 4.0
	_poly(ci, PackedVector2Array([
		base + side * 4.6,
		base - side * 4.6,
		tip,
	]), Color("9aa3b0"))
	_line(ci, base + side * 4.2, tip, Color("e8edf2"), 1.2)
	_line(ci, base, tip - n * 2.0, Color("d24545"), 2.3)


static func _is_quiet(cycle: String) -> bool:
	return cycle == "bow" or cycle == "crossbow" or cycle == "staff" or cycle == "scroll" or cycle == "bomb_dive" or cycle == "bomb_throw"


static func _cycle_id(paint: String, weapon: String) -> String:
	if weapon == "bow" or weapon == "crossbow":
		return weapon
	if paint == "hero":
		return "hero_blade"
	match paint:
		"horse":
			return "horse"
		"assassin":
			return "assassin"
		"runner", "scout":
			return "runner"
		"suicide":
			return "bomb_dive"
		"bomber", "satchel":
			return "bomb_throw"
		_:
			return weapon


static func tale_span(name: String) -> float:
	match name:
		"small", "loom", "edge":
			return 6.4
		"vow", "draw", "weigh", "read", "cost", "mend", "yield":
			return 5.6
		"rein", "creep", "pace", "parade", "rush":
			return 4.6
		_:
			return 4.8


static func _motion(phase: String, t: float, clock: float, cycle: String, beat: int, tale: String = "") -> Dictionary:
	var pose := _sample(cycle, 0, 0.0)
	var lean := _num(pose, "lean")
	var squat := _num(pose, "squat")
	var step := sin(clock * 1.7) * 0.12
	var breath := sin(clock * 2.1) * 0.8
	var rise := _num(pose, "rise")
	var tilt := _num(pose, "tilt")
	var rear := _vec(pose, "rear")
	var front := _vec(pose, "front")
	var tip := _vec(pose, "tip")
	match phase:
		"debut":
			rise = (1.0 - t) * 22.0
			squat = (1.0 - t) * 8.0
			step = lerpf(0.7, 0.0, t)
			tilt = lerpf(0.35, tilt, t)
			breath = 0.0
			rear = Vector2(-8.0, 12.0).lerp(rear, t)
			front = Vector2(4.0, 12.0).lerp(front, t)
			tip = Vector2(6.0, 16.0).lerp(tip, t)
		"march":
			step = sin(clock * 8.0)
			if cycle == "runner":
				step = sin(clock * 11.0) * 1.2
			lean += 3.5
			squat += absf(step) * 2.0
			breath = 0.2
			tilt += 0.12 + step * 0.04
			var bob := Vector2(step * 1.6, absf(step) * 1.1)
			rear += bob
			front += bob
			tip += bob
		"act":
			pose = _sample(cycle, beat, t)
			lean = _num(pose, "lean")
			squat = _num(pose, "squat")
			step = _num(pose, "step")
			tilt = _num(pose, "tilt")
			rise = _num(pose, "rise")
			breath = 0.0
			rear = _vec(pose, "rear")
			front = _vec(pose, "front")
			tip = _vec(pose, "tip")
			if cycle == "runner":
				step = sin(clock * 11.0) * 1.15
			elif cycle == "horse":
				step = sin(clock * 8.0)
		"hurt":
			lean = lerpf(-10.0, lean, t)
			squat = lerpf(10.0, squat, t)
			step = lerpf(-1.6, 0.0, t)
			tilt = lerpf(-1.05, tilt, t)
			breath = 0.0
			rear = Vector2(-14.0, 12.0).lerp(rear, t)
			front = Vector2(-2.0, 12.0).lerp(front, t)
			tip = Vector2(-4.0, 16.0).lerp(tip, t)
		"tale":
			return _tale(tale, t, clock)
		"fall":
			squat = lerpf(2.0, 18.0, t)
			lean = lerpf(0.0, 10.0, t)
			step = lerpf(0.0, 1.1, t)
			tilt = lerpf(0.0, 1.25, t)
			breath = 0.0
			rise = 0.0
			rear = rear.lerp(Vector2(-4.0, 14.0), t)
			front = front.lerp(Vector2(10.0, 12.0), t)
			tip = tip.lerp(Vector2(16.0, 14.0), t)
		"model":
			lean = -0.5
			squat = 0.0
			step = 0.18
			breath = 0.0
			rise = 0.0
			tilt = -0.06
			rear = Vector2(3.0, 10.0)
			front = Vector2(8.0, 3.0)
			tip = Vector2(8.0, 20.0)
			if cycle == "bow" or cycle == "crossbow":
				rear = Vector2(6.0, 2.0)
				front = Vector2(10.0, 1.0)
				tip = Vector2(10.0, 1.0)
			elif cycle == "staff" or cycle == "polearm":
				rear = Vector2(2.0, 8.0)
				front = Vector2(5.0, 2.0)
				tip = Vector2(4.0, -22.0)
			elif cycle == "spear":
				rear = Vector2(2.0, 6.0)
				front = Vector2(8.0, 4.0)
				tip = Vector2(6.0, -24.0)
			elif cycle == "axe" or cycle == "hammer":
				rear = Vector2(2.0, 8.0)
				front = Vector2(8.0, 3.0)
				tip = Vector2(4.0, -20.0)
			elif cycle == "shield":
				rear = Vector2(2.0, 10.0)
				front = Vector2(6.0, 2.0)
				tip = Vector2(6.0, 2.0)
			elif cycle == "scroll":
				rear = Vector2(4.0, 2.0)
				front = Vector2(8.0, 1.0)
				tip = Vector2(8.0, 1.0)
			elif cycle == "bomb_dive" or cycle == "bomb_throw":
				rear = Vector2(3.0, 8.0)
				front = Vector2(8.0, 4.0)
				tip = Vector2(10.0, 2.0)
		"poster":
			return _poster_pose(tale)
	return {
		"lean": lean,
		"squat": squat,
		"step": step,
		"breath": breath,
		"rise": rise,
		"tilt": tilt,
		"rear": rear,
		"front": front,
		"tip": tip,
	}


static func _tale(name: String, along: float, clock: float) -> Dictionary:
	var keys := _tale_keys(name)
	var count := keys.size()
	if count < 2:
		return _motion("idle", 0.0, clock, "katana", 0)
	var wrapped := clampf(along, 0.0, 0.999) * float(count)
	var index := int(wrapped) % count
	var next := (index + 1) % count
	var blend := wrapped - float(int(wrapped))
	blend = blend * blend * (3.0 - 2.0 * blend)
	var left: Array = keys[index]
	var right: Array = keys[next]
	return {
		"lean": lerpf(float(left[0]), float(right[0]), blend),
		"squat": lerpf(float(left[1]), float(right[1]), blend),
		"step": lerpf(float(left[2]), float(right[2]), blend),
		"breath": sin(clock * 1.5) * float(left[3]),
		"rise": lerpf(float(left[4]), float(right[4]), blend),
		"tilt": lerpf(float(left[5]), float(right[5]), blend),
		"rear": Vector2(float(left[6]), float(left[7])).lerp(Vector2(float(right[6]), float(right[7])), blend),
		"front": Vector2(float(left[8]), float(left[9])).lerp(Vector2(float(right[8]), float(right[9])), blend),
		"tip": Vector2(float(left[10]), float(left[11])).lerp(Vector2(float(right[10]), float(right[11])), blend),
	}


static func _tk(lean: float, squat: float, step: float, breath: float, rise: float, tilt: float, rx: float, ry: float, fx: float, fy: float, tx: float, ty: float) -> Array:
	return [lean, squat, step, breath, rise, tilt, rx, ry, fx, fy, tx, ty]


static func _tale_keys(name: String) -> Array:
	match name:
		"small":
			return [
				_tk(-6, 8, 0.1, 0.35, 1, -0.42, -2, 8, 2, 7, 3, 10),
				_tk(-8, 11, -0.15, 0.2, 2, -0.55, -1, 9, 1, 8, 2, 11),
				_tk(-12, 10, -0.7, 0.15, 2, -0.48, -4, 10, 0, 9, 1, 12),
				_tk(-7, 9, -0.2, 0.3, 1, -0.4, -2, 8, 2, 7, 3, 10),
			]
		"pace":
			return [
				_tk(3, 1, -0.9, 0.25, 0, 0.08, -8, 8, 6, 4, 10, 16),
				_tk(4, 2, 0.1, 0.2, 0, 0.1, -2, 6, 9, 3, 14, 12),
				_tk(3, 1, 0.95, 0.25, 0, 0.06, 4, 7, 11, 5, 16, 18),
				_tk(4, 2, -0.1, 0.2, 0, 0.1, -3, 6, 8, 3, 12, 14),
			]
		"still":
			return [
				_tk(0, 0, 0.08, 0.7, 0, 0.12, -4, 8, 7, 3, 9, 18),
				_tk(-1, 0, 0.16, 0.85, 0, -0.08, -3, 7, 8, 2, 8, 8),
				_tk(1, 0, 0.05, 0.7, 0, -0.18, -4, 8, 7, 2, 8, 4),
				_tk(0, 0, 0.1, 0.75, 0, 0.04, -4, 8, 7, 3, 9, 14),
			]
		"vow":
			return [
				_tk(0, 1, 0.1, 0.4, 0, 0.05, -2, 8, 6, 6, 8, 16),
				_tk(-2, 2, 0.0, 0.3, 0, -0.2, -6, 2, 4, -2, 2, -28),
				_tk(-1, 0, 0.05, 0.55, 0, -0.28, -4, -2, 5, -6, 1, -36),
				_tk(-1, 0, 0.05, 0.6, 0, -0.22, -4, 0, 5, -4, 2, -30),
				_tk(1, 1, 0.12, 0.4, 0, 0.02, -2, 6, 8, 2, 12, 8),
			]
		"guard":
			return [
				_tk(1, 1, 0.15, 0.45, 0, 0.04, -3, 6, 8, 2, 14, 6),
				_tk(2, 2, 0.2, 0.4, 0, -0.06, -2, 4, 10, -1, 18, -6),
				_tk(2, 2, 0.12, 0.55, 0, -0.04, -2, 4, 10, -1, 18, -4),
				_tk(1, 1, 0.16, 0.45, 0, 0.02, -3, 6, 8, 2, 14, 4),
			]
		"ask":
			return [
				_tk(0, 0, 0.1, 0.5, 0, 0.02, -4, 8, 6, 4, 8, 12),
				_tk(2, 0, 0.2, 0.4, 0, -0.08, -3, 6, 16, 1, 28, 2),
				_tk(3, 0, 0.15, 0.55, 0, -0.12, -3, 6, 18, 0, 32, 1),
				_tk(1, 0, 0.1, 0.5, 0, 0.0, -4, 7, 8, 3, 12, 8),
			]
		"edge":
			return [
				_tk(0, 0, 0.1, 0.6, 0, 0.16, -4, 8, 7, 4, 9, 16),
				_tk(6, 1, 0.35, 0.4, 0, 0.28, -2, 6, 12, 2, 16, 10),
				_tk(2, 2, -0.2, 0.35, 1, 0.1, -6, 8, 4, 6, 6, 14),
				_tk(1, 0, 0.08, 0.7, 0, 0.2, -4, 8, 7, 3, 8, 16),
			]
		"low":
			return [
				_tk(1, 1, 0.05, 0.45, 0, 0.06, -5, 10, 6, 8, 8, 20),
				_tk(0, 0, 0.12, 0.55, 0, 0.02, -4, 9, 7, 7, 9, 18),
				_tk(1, 1, -0.05, 0.45, 0, 0.08, -5, 10, 6, 8, 7, 22),
				_tk(0, 0, 0.08, 0.5, 0, 0.04, -4, 9, 7, 7, 9, 19),
			]
		"offer":
			return [
				_tk(0, 2, 0.1, 0.4, 0, 0.1, -2, 8, 6, 6, 8, 10),
				_tk(1, 1, 0.15, 0.35, 0, -0.05, 2, 4, 14, 2, 26, 4),
				_tk(2, 3, 0.1, 0.4, 1, 0.18, 2, 6, 14, 4, 24, 8),
				_tk(1, 1, 0.12, 0.4, 0, 0.02, 0, 5, 10, 3, 16, 6),
			]
		"draw":
			return [
				_tk(0, 0, 0.1, 0.4, 0, 0.04, 2, 6, 8, 4, 10, 4),
				_tk(-1, 1, 0.05, 0.3, 0, -0.06, -2, 2, 12, 1, 16, 0),
				_tk(-3, 1, -0.05, 0.25, 0, -0.1, -8, 1, 14, 0, 18, -1),
				_tk(-3, 1, -0.05, 0.45, 0, -0.08, -8, 1, 14, 0, 18, -1),
				_tk(0, 0, 0.1, 0.4, 0, 0.02, 2, 5, 8, 3, 10, 3),
			]
		"plant":
			return [
				_tk(2, 1, 0.4, 0.35, 0, 0.08, -6, 4, 8, 2, 22, -8),
				_tk(4, 2, 0.15, 0.3, 0, 0.04, -2, 6, 12, 3, 30, 2),
				_tk(3, 3, 0.05, 0.5, 0, 0.02, -2, 8, 10, 4, 28, 6),
				_tk(3, 2, 0.08, 0.45, 0, 0.04, -3, 7, 10, 3, 26, 4),
			]
		"brace":
			return [
				_tk(1, 2, 0.2, 0.4, 0, 0.02, -4, 8, 8, 2, 8, 2),
				_tk(-2, 5, 0.45, 0.25, 1, -0.08, -3, 8, 10, 1, 10, 1),
				_tk(-1, 4, 0.35, 0.45, 0, -0.02, -3, 7, 10, 1, 10, 1),
				_tk(1, 2, 0.15, 0.4, 0, 0.04, -4, 8, 8, 2, 8, 2),
			]
		"rein":
			return [
				_tk(4, 1, -1.0, 0.2, 0, 0.12, -4, 6, 8, 2, 12, 8),
				_tk(3, 2, 0.2, 0.25, 0, 0.08, -2, 5, 7, 2, 10, 6),
				_tk(1, 0, 0.15, 0.45, 0, -0.04, -2, 6, 6, 2, 8, 4),
				_tk(0, 0, 0.08, 0.6, 0, -0.1, -3, 7, 6, 3, 7, 6),
			]
		"slip":
			return [
				_tk(0, 1, 0.1, 0.3, 0, 0.02, -4, 6, 8, 3, 12, 8),
				_tk(-10, 3, -0.8, 0.15, 0, -0.35, -10, 8, 0, 6, 2, 10),
				_tk(-8, 2, -0.4, 0.2, 1, -0.2, -8, 6, 2, 4, 4, 6),
				_tk(2, 1, 0.3, 0.3, 0, 0.12, -2, 5, 10, 2, 16, 4),
			]
		"weigh":
			return [
				_tk(1, 1, 0.1, 0.4, 0, 0.06, -4, 10, 6, 8, 8, 22),
				_tk(-2, 3, 0.05, 0.25, 0, -0.25, -8, 2, 2, -4, -2, -30),
				_tk(-4, 4, 0.0, 0.35, 1, -0.18, -6, 4, 1, 2, 4, -8),
				_tk(-1, 2, 0.08, 0.45, 0, 0.04, -3, 8, 5, 6, 8, 16),
			]
		"rush":
			return [
				_tk(6, 2, -1.15, 0.1, 0, 0.2, -6, 6, 10, 2, 14, 2),
				_tk(7, 3, 1.05, 0.1, 0, 0.22, -4, 5, 12, 2, 16, 1),
				_tk(2, 4, 0.2, 0.2, 1, 0.05, -2, 6, 8, 4, 10, 2),
				_tk(1, 2, 0.05, 0.35, 0, 0.0, -2, 7, 7, 5, 9, 3),
			]
		"cost":
			return [
				_tk(4, 1, 0.7, 0.2, 0, 0.1, -4, 6, 9, 3, 12, 2),
				_tk(1, 3, 0.1, 0.25, 0, 0.2, -2, 8, 8, 6, 10, 6),
				_tk(2, 10, 0.2, 0.2, 4, 0.45, -2, 12, 6, 10, 8, 12),
				_tk(1, 12, 0.1, 0.25, 5, 0.4, -1, 12, 5, 11, 7, 13),
			]
		"mend":
			return [
				_tk(0, 0, 0.08, 0.55, 0, 0.02, -2, 6, 6, 4, 6, -8),
				_tk(1, 0, 0.1, 0.4, 0, -0.06, -1, 2, 12, 0, 8, -22),
				_tk(2, 1, 0.12, 0.6, 0, -0.04, 0, 3, 16, 1, 22, -6),
				_tk(1, 0, 0.08, 0.55, 0, 0.0, -2, 5, 8, 3, 8, -4),
			]
		"read":
			return [
				_tk(1, 1, 0.05, 0.4, 0, 0.16, 2, 6, 8, 4, 10, 2),
				_tk(2, 1, 0.08, 0.35, 0, 0.22, 4, 4, 12, 3, 16, 1),
				_tk(0, 0, 0.05, 0.3, 0, -0.16, 1, 2, 8, -2, 6, -18),
				_tk(0, 0, 0.05, 0.45, 0, -0.1, 2, 3, 8, 0, 7, -10),
			]
		"wide":
			return [
				_tk(0, 2, 0.55, 0.35, 0, 0.04, -6, 8, 8, 6, 4, 16),
				_tk(0, 3, 0.85, 0.5, 0, 0.0, -4, 6, 6, 2, 2, -6),
				_tk(1, 2, 0.7, 0.7, 0, -0.04, -2, 4, 8, 1, 6, -16),
				_tk(0, 2, 0.6, 0.45, 0, 0.02, -5, 8, 7, 5, 4, 10),
			]
		"shun":
			return [
				_tk(1, 0, 0.1, 0.3, 0, -0.02, -4, 7, 8, 3, 10, 8),
				_tk(3, 0, 0.25, 0.25, 0, -0.08, -3, 6, 16, 1, 30, 2),
				_tk(3, 0, 0.2, 0.35, 0, -0.06, -3, 6, 16, 1, 30, 2),
				_tk(1, 0, 0.1, 0.3, 0, 0.0, -4, 7, 8, 3, 12, 8),
			]
		"away":
			return [
				_tk(2, 1, 0.3, 0.3, 0, 0.2, -8, 6, 4, 6, 2, 12),
				_tk(4, 1, 0.8, 0.2, 0, 0.28, -10, 7, 2, 8, 0, 14),
				_tk(3, 1, 0.4, 0.25, 0, 0.22, -8, 6, 3, 7, 1, 12),
				_tk(2, 1, 0.2, 0.3, 0, 0.16, -6, 6, 4, 6, 2, 10),
			]
		"creep":
			return [
				_tk(5, 4, -0.7, 0.2, 1, 0.22, -6, 8, 8, 5, 12, 10),
				_tk(6, 5, 0.15, 0.15, 1, 0.26, -4, 8, 10, 4, 14, 8),
				_tk(5, 4, 0.75, 0.2, 1, 0.2, -2, 7, 11, 5, 16, 12),
				_tk(6, 5, -0.1, 0.15, 1, 0.24, -5, 8, 9, 5, 13, 10),
			]
		"parade":
			return [
				_tk(2, 1, -0.65, 0.3, 0, 0.06, -6, 6, 8, 2, 14, -4),
				_tk(2, 2, 0.05, 0.25, 0, 0.04, -4, 6, 9, 2, 16, -2),
				_tk(2, 1, 0.7, 0.3, 0, 0.06, -2, 6, 10, 2, 18, -4),
				_tk(2, 2, 0.0, 0.25, 0, 0.04, -4, 6, 9, 2, 15, -2),
			]
		"loom":
			return [
				_tk(0, 1, 0.05, 0.9, 0, 0.02, -3, 6, 6, 2, 4, -34),
				_tk(1, 0, 0.08, 1.1, 0, -0.04, -2, 4, 7, 1, 5, -38),
				_tk(0, 1, 0.04, 0.95, 0, 0.06, -3, 6, 6, 2, 4, -32),
				_tk(-1, 1, 0.06, 0.8, 0, 0.1, -4, 7, 5, 3, 3, -28),
			]
		"yield":
			return [
				_tk(1, 1, 0.1, 0.3, 0, 0.05, -4, 6, 8, 3, 12, 8),
				_tk(-4, 6, -0.4, 0.15, 2, -0.35, -6, 10, 3, 8, 6, 14),
				_tk(-2, 12, 0.15, 0.2, 6, 0.55, -2, 14, 4, 12, 6, 16),
				_tk(-1, 13, 0.1, 0.25, 6, 0.48, -2, 14, 4, 12, 6, 16),
			]
		"ordered":
			return [
				_tk(1, 0, 0.05, 0.15, 0, 0.02, -4, 6, 8, 2, 14, 2),
				_tk(1, 0, 0.05, 0.15, 0, 0.02, -4, 6, 8, 2, 14, 2),
				_tk(1, 1, 0.2, 0.2, 0, -0.04, -3, 5, 9, 1, 16, -2),
				_tk(1, 0, 0.05, 0.15, 0, 0.02, -4, 6, 8, 2, 14, 2),
			]
		_:
			return [
				_tk(0, 0, 0.08, 0.6, 0, 0.04, -4, 8, 7, 3, 9, 14),
				_tk(0, 0, 0.12, 0.7, 0, -0.04, -3, 7, 8, 2, 8, 10),
				_tk(0, 0, 0.08, 0.6, 0, 0.02, -4, 8, 7, 3, 9, 14),
			]


static func _num(row: Dictionary, key: String) -> float:
	return float(row[key])


static func _vec(row: Dictionary, key: String) -> Vector2:
	return row[key] as Vector2


static func _sample(cycle: String, beat: int, along: float) -> Dictionary:
	var frames := _frames(cycle)
	var i := clampi(beat, 0, 3)
	var a := frames[i] as Dictionary
	var b := frames[i + 1] as Dictionary
	var stay := clampf(along, 0.0, 1.0)
	var eased := 1.0 - (1.0 - stay) * (1.0 - stay)
	return _mix(a, b, eased)


static func _mix(a: Dictionary, b: Dictionary, amount: float) -> Dictionary:
	return {
		"rear": _vec(a, "rear").lerp(_vec(b, "rear"), amount),
		"front": _vec(a, "front").lerp(_vec(b, "front"), amount),
		"tip": _vec(a, "tip").lerp(_vec(b, "tip"), amount),
		"lean": lerpf(_num(a, "lean"), _num(b, "lean"), amount),
		"squat": lerpf(_num(a, "squat"), _num(b, "squat"), amount),
		"step": lerpf(_num(a, "step"), _num(b, "step"), amount),
		"tilt": lerpf(_num(a, "tilt"), _num(b, "tilt"), amount),
		"rise": lerpf(_num(a, "rise"), _num(b, "rise"), amount),
	}


static func _f(rx: float, ry: float, fx: float, fy: float, tx: float, ty: float, lean: float, squat: float, step: float, tilt: float, rise: float = 0.0) -> Dictionary:
	return {
		"rear": Vector2(rx, ry),
		"front": Vector2(fx, fy),
		"tip": Vector2(tx, ty),
		"lean": lean,
		"squat": squat,
		"step": step,
		"tilt": tilt,
		"rise": rise,
	}


static func _k(arm: float, tilt: float, squat: float, step: float, lean: float, rise: float = 0.0) -> Dictionary:
	return {"arm": arm, "tilt": tilt, "squat": squat, "step": step, "lean": lean, "rise": rise}


# Frame 0 is the carry. Beat i eases from frame i to frame i + 1.
# Hands and the weapon tip are offsets from the chest: +x is forward, +y is down.
static func _frames(cycle: String) -> Array:
	match cycle:
		"bow":
			return [
				_f(8, 6, 14, -2, 14, -2, 1, 0, 0.1, 0.04),
				_f(-16, 8, 14, -2, -16, 2, -1, 0.4, -0.2, -0.08),
				_f(10, -1, 16, -4, 12, -2, 1, 0.2, 0.1, 0.04),
				_f(1, -13, 20, -6, 2, -12, -2, 0.6, -0.15, -0.16),
				_f(8, 5, 14, -1, 32, -2, 2, 0, 0.2, 0.08),
			]
		"crossbow":
			return [
				_f(2, 6, 12, 8, 20, 6, 1, 0, 0.1, 0.04),
				_f(-12, 14, 10, 8, -4, 12, 0, 1.2, -0.15, 0.02),
				_f(4, 6, 14, 5, 22, 4, 1, 0.3, 0.1, 0.02),
				_f(0, -8, 16, -10, 24, -10, -1, 0.4, 0.05, -0.1),
				_f(4, 4, 12, 4, 36, 2, 2, 0, 0.2, 0.1),
			]
		"nodachi":
			return [
				_f(-2, -4, 6, -10, 8, -32, 1, 0, 0.1, 0.06),
				_f(0, 8, 8, 4, 16, 16, 0, 0.4, 0.05, 0.02),
				_f(-14, -8, -6, -18, -24, -4, -5, 1, -0.5, -0.42),
				_f(6, 6, 14, 0, 38, 18, 8, 0.3, 1.1, 0.4),
				_f(0, -2, 6, -8, 10, -26, 1, 0.2, 0.1, 0.08),
			]
		"saber_navy":
			return [
				_f(-9, 0, 6, 2, 16, 26, 2, 0, 0.25, 0.04),
				_f(2, 8, 8, 4, 6, -36, 0, 0.2, 0.4, 0.02),
				_f(-2, 0, 4, -6, -16, -34, -1, 0.3, 0.7, -0.16),
				_f(4, 6, 12, 2, 38, 14, 6, 0.2, 1.0, 0.22),
				_f(-7, 2, 6, 6, 14, 24, 2, 0.1, 0.25, 0.04),
			]
		"shield":
			return [
				_f(0, 6, 11, 1, 11, 1, 1, 0.2, 0.1, 0.04),
				_f(-2, 2, 7, -16, 7, -16, -1, 1, -0.1, -0.2),
				_f(-4, 6, 6, -14, 6, -14, -2, 6.5, -0.25, -0.08),
				_f(-10, 4, 24, -1, 24, -1, 6, 0.4, 1.1, 0.32),
				_f(0, 6, 11, 1, 11, 1, 1, 0.2, 0.1, 0.04),
			]
		"spear":
			return [
				_f(-4, 3, 12, 0, 26, -2, 2, 0, 0.15, 0.05),
				_f(-18, 7, 8, 1, 22, -1, -2, 0.4, -0.7, -0.12),
				_f(-10, 3, 14, -1, 32, -2, 1, 0.2, 0.15, 0.02),
				_f(4, 2, 22, -2, 48, -2, 7, 0.2, 1.25, 0.22),
				_f(-4, 3, 12, 0, 26, -2, 2, 0, 0.15, 0.05),
			]
		"polearm":
			return [
				_f(1, 12, 3, -2, 4, -40, 1, 0, 0.1, 0.06),
				_f(-6, -8, 0, -18, -18, -30, -3, 0.6, -0.4, -0.28),
				_f(-14, 8, 10, -2, 28, -8, 1, 0.2, 0.1, 0.02),
				_f(2, 4, 20, -4, 50, -6, 7, 0.2, 1.15, 0.24),
				_f(1, 12, 3, -2, 4, -40, 1, 0, 0.1, 0.06),
			]
		"axe":
			return [
				_f(-2, 0, 6, -10, 12, -28, 1, 0.3, 0.1, 0.06),
				_f(-6, 12, 2, 8, -18, 20, -1, 1.6, -0.3, 0.1),
				_f(-2, -16, 4, -24, 2, -42, -4, 1.2, -0.15, -0.45),
				_f(4, 6, 14, 10, 26, 18, 6, 6, 0.9, 0.48),
				_f(0, -4, 6, -12, 10, -24, 1, 0.4, 0.1, 0.08),
			]
		"hammer":
			return [
				_f(-2, 10, 6, 8, 10, 4, 1, 0.5, 0.05, 0.04),
				_f(0, 9, 6, 7, 9, 3, 0, 0.8, -0.1, 0.02),
				_f(-2, -6, 5, -14, 12, -28, -2, 4.5, -0.3, -0.28),
				_f(6, 8, 14, 12, 22, 20, 5, 1.4, 1.0, 0.4),
				_f(2, 2, 8, -2, 12, -10, 1, 0.6, 0.1, 0.06),
			]
		"shortsword":
			return [
				_f(2, 12, 8, 5, 11, 22, 1, 0, 0.1, 0.04),
				_f(6, 2, 8, 3, 8, -8, 0, 0.4, -0.15, -0.04),
				_f(-3, -13, 5, 1, 1, -30, -2, 1, -0.2, -0.18),
				_f(12, 4, 8, 3, 14, 20, 4, 0.2, 0.75, 0.38),
				_f(2, 12, 8, 5, 11, 22, 1, 0, 0.1, 0.04),
			]
		"runner":
			return [
				_f(-6, 6, 16, 1, 28, 0, 2, 0.2, 0.4, 0.08),
				_f(-4, 8, 14, 7, 26, 6, 1, 2.6, 0.5, 0.18),
				_f(-4, 6, 18, 5, 30, 3, 2, 1.4, 0.6, 0.1),
				_f(-2, 4, 28, 0, 42, -1, 3, 0.4, 0.7, 0.08),
				_f(-6, 5, 12, 1, 22, 0, 2, 0.2, 0.5, 0.06),
			]
		"assassin":
			return [
				_f(-4, 10, 8, 8, -2, 18, 1, 3.2, 0.25, 0.06),
				_f(-2, 12, 6, 12, -4, 20, 0, 7.5, -0.1, 0.08),
				_f(-2, 10, 5, 11, 2, 16, 1, 6.5, 0.1, 0.04),
				_f(2, 2, 20, -4, 34, -8, 6, 0.8, 0.6, 0.3),
				_f(-4, 10, 8, 8, -2, 18, 1, 3.2, 0.3, 0.06),
			]
		"horse":
			return [
				_f(10, 4, 4, 10, 8, 18, 0, 0, 0.2, 0.02),
				_f(8, 2, 2, -6, 2, -28, 1, 0, 0.3, -0.06),
				_f(6, 4, 14, 2, 30, 8, 11, 0, 0.4, 0.12),
				_f(4, 6, 20, 6, 40, 12, 13, 0, 0.5, 0.16),
				_f(8, 3, 4, 2, 14, -6, 1, 0, 0.2, 0.02),
			]
		"bomb_dive":
			return [
				_f(-4, 8, 3, 12, 4, 14, 1, 0.2, 0.1, 0.04),
				_f(0, 6, 6, 4, 6, 2, 0, 0.6, 0, 0.02),
				_f(1, 3, 9, 1, 5, -1, 1, 0.8, 0.15, -0.04),
				_f(6, 10, 14, 12, 20, 14, 10, 5, 1.0, 0.7),
				_f(8, 12, 16, 14, 26, 16, 12, 6, 0.8, 0.85),
			]
		"bomb_throw":
			return [
				_f(-6, 8, 2, 12, 0, 14, 1, 0.2, 0.1, 0.04),
				_f(-2, 4, 8, 2, 10, 0, 0, 0.4, 0, 0.02),
				_f(-4, 4, -14, -10, -18, -14, -1, 0.6, -0.2, -0.25),
				_f(2, 2, 22, -12, 38, -18, 5, 0.2, 0.4, 0.28),
				_f(0, 4, 14, -2, 22, -6, 2, 0.2, 0.15, 0.08),
			]
		"staff":
			return [
				_f(1, 8, 6, 4, 5, -30, 0, 0, 0.05, -0.04),
				_f(0, 10, 4, 8, 3, -28, 0, 0.8, 0, 0.02),
				_f(-2, -14, 4, 6, 3, -32, -1, 0.2, 0.05, -0.12, -2),
				_f(2, -4, 6, 2, 4, -30, 0, 0, 0.1, -0.06, -1),
				_f(1, 8, 6, 4, 5, -30, 0, 0, 0.05, -0.04),
			]
		"scroll":
			return [
				_f(2, 12, 6, 12, 4, 12, 0, 0.2, 0.05, 0.02),
				_f(4, 2, 8, 2, 6, 2, 0, 0.3, 0, -0.04, 0.4),
				_f(-6, 0, 16, -2, 5, -1, -1, 0.2, 0.05, -0.1, -1),
				_f(-5, 2, 15, 1, 5, 1, 0, 0, 0.05, -0.06, -1.5),
				_f(2, 12, 6, 12, 4, 12, 0, 0.2, 0.05, 0.02),
			]
		"hero_blade":
			return [
				_f(-6, 4, 12, 1, 40, 2, -2, 0.4, -0.2, -0.08),
				_f(-10, 2, -2, 0, -16, 1, 0, 0.3, 0.05, -0.04),
				_f(10, 8, 18, 12, 48, 30, 10, 0.2, 1.55, 0.46),
				_f(-2, -14, 2, -18, 2, -50, -4, 0.5, 0.25, -0.5),
				_f(2, 12, 4, 16, 3, 74, 3, 8.0, 0.2, 0.08),
			]
		"katana", "dagger":
			return [
				_f(3, 12, 10, 5, 12, 22, 1, 0, 0.1, 0.04),
				_f(4, 2, 8, 3, 2, -12, 0, 0.4, -0.2, -0.06),
				_f(-2, -16, 6, 0, -4, -38, -5, 1.2, -0.75, -0.4),
				_f(16, -1, 18, 3, 42, 1, 8, 0.2, 1.15, 0.28),
				_f(3, 11, 9, 5, 13, 21, 1, 0, 0.15, 0.05),
			]
		_:
			return [
				_f(3, 12, 10, 5, 12, 22, 1, 0, 0.1, 0.04),
				_f(4, 2, 8, 3, 2, -12, 0, 0.4, -0.2, -0.06),
				_f(-2, -16, 6, 0, -4, -38, -5, 1.2, -0.75, -0.4),
				_f(16, -1, 18, 3, 42, 1, 8, 0.2, 1.15, 0.28),
				_f(3, 11, 9, 5, 13, 21, 1, 0, 0.15, 0.05),
			]


static func _back(ci: CanvasItem, chest: Vector2, faction: String, weapon: String, cloth: Color, trim: Color, pack: bool, snap: float) -> void:
	if faction == "soldier":
		if pack:
			_box(ci, Rect2(chest.x - 16.0, chest.y - 2.0, 10.0, 14.0), cloth.darkened(0.35))
			_line(ci, chest + Vector2(-14.0, -2.0), chest + Vector2(-6.0, -8.0), cloth.darkened(0.2), 2.0)
		return
	if faction == "ninja":
		var hem_n := chest + Vector2(-8.0, 10.0)
		if snap > 10.0:
			hem_n = chest + Vector2(6.0, 6.0)
		_poly(ci, PackedVector2Array([
			chest + Vector2(-2.0, -4.0),
			chest + Vector2(2.0, -2.0),
			hem_n,
		]), trim.darkened(0.2))
		if weapon == "bow":
			_box(ci, Rect2(chest.x - 13.0, chest.y - 4.0, 7.0, 13.0), cloth.lightened(0.08))
			_line(ci, chest + Vector2(-11.0, -6.0), chest + Vector2(-9.0, -1.0), trim, 1.3)
		return
	var hem := chest + Vector2(-18.0, 24.0)
	if snap > 10.0:
		hem = chest + Vector2(8.0 + snap * 0.42, 8.0)
		_poly(ci, PackedVector2Array([
			chest + Vector2(-2.0, -8.0),
			chest + Vector2(5.0, -1.0),
			hem,
			chest + Vector2(-8.0, 6.0),
		]), trim.darkened(0.1))
	else:
		var trail := 14.0 + maxf(0.0, -snap) * 0.2
		hem = chest + Vector2(-16.0 - trail * 0.28, 22.0)
		_poly(ci, PackedVector2Array([
			chest + Vector2(-4.0, -8.0),
			chest + Vector2(-10.0, 2.0),
			hem,
			chest + Vector2(2.0, 8.0),
		]), trim.darkened(0.15))
	if weapon == "bow":
		_box(ci, Rect2(chest.x - 13.0, chest.y - 4.0, 7.0, 13.0), cloth.lightened(0.08))
		_line(ci, chest + Vector2(-11.0, -6.0), chest + Vector2(-9.0, -1.0), trim, 1.3)


const HERO_ART = [
	preload("res://art/hero/f0.png"),
	preload("res://art/hero/f1.png"),
	preload("res://art/hero/f2.png"),
	preload("res://art/hero/f3.png"),
	preload("res://art/hero/f4.png"),
	preload("res://art/hero/f5.png"),
	preload("res://art/hero/f6.png"),
	preload("res://art/hero/f7.png"),
]

const HERO_SWING = [
	preload("res://art/hero/s00.png"),
	preload("res://art/hero/s01.png"),
	preload("res://art/hero/s02.png"),
	preload("res://art/hero/s03.png"),
	preload("res://art/hero/s10.png"),
	preload("res://art/hero/s11.png"),
	preload("res://art/hero/s12.png"),
	preload("res://art/hero/s13.png"),
	preload("res://art/hero/s20.png"),
	preload("res://art/hero/s21.png"),
	preload("res://art/hero/s22.png"),
	preload("res://art/hero/s23.png"),
]


static func hero_walk(slot: int) -> Texture2D:
	return HERO_ART[clampi(slot, 0, 3)]


static func hero_swing(hit: int, frame: int) -> Texture2D:
	var index := clampi(hit, 0, 2) * 4 + clampi(frame, 0, 3)
	return HERO_SWING[index]


const HERO_BARE = [
	preload("res://art/hero/bare/f0.png"),
	preload("res://art/hero/bare/f1.png"),
	preload("res://art/hero/bare/f2.png"),
	preload("res://art/hero/bare/f3.png"),
	preload("res://art/hero/bare/f4.png"),
	preload("res://art/hero/bare/f5.png"),
	preload("res://art/hero/bare/f6.png"),
	preload("res://art/hero/bare/f7.png"),
]

const HERO_BARE_SWING = [
	preload("res://art/hero/bare/s00.png"),
	preload("res://art/hero/bare/s01.png"),
	preload("res://art/hero/bare/s02.png"),
	preload("res://art/hero/bare/s03.png"),
	preload("res://art/hero/bare/s10.png"),
	preload("res://art/hero/bare/s11.png"),
	preload("res://art/hero/bare/s12.png"),
	preload("res://art/hero/bare/s13.png"),
	preload("res://art/hero/bare/s20.png"),
	preload("res://art/hero/bare/s21.png"),
	preload("res://art/hero/bare/s22.png"),
	preload("res://art/hero/bare/s23.png"),
]

# Texture-pixel fist for f0-f7, then the twelve swing frames.
# x, y, blade dir x, blade dir y, blade length. Measured from the painted hilt.
static var HERO_HAND := PackedFloat32Array([
	195.87, 308.43, 0.9726, 0.2326, 78.00,
	225.75, 281.36, 0.5356, -0.8445, 78.00,
	222.32, 295.15, 0.9997, -0.0264, 78.00,
	177.90, 305.49, 0.9326, 0.3610, 78.00,
	256.39, 277.18, 0.9355, 0.3535, 78.00,
	182.45, 303.93, 0.8871, 0.4615, 78.00,
	195.96, 249.12, -0.1277, -0.9918, 99.58,
	156.59, 290.95, 0.2943, 0.9557, 78.00,
	158.01, 228.52, -0.7725, -0.6350, 78.00,
	261.39, 277.45, 0.9847, -0.1741, 96.00,
	242.39, 277.18, 0.9355, 0.3535, 78.00,
	242.10, 298.46, 0.7288, 0.6847, 78.00,
	190.60, 230.23, -0.5738, -0.8190, 78.00,
	246.57, 303.79, 0.8007, 0.5991, 78.00,
	237.45, 303.93, 0.8871, 0.4615, 78.00,
	165.83, 285.20, 0.8894, 0.4572, 78.00,
	229.81, 253.29, 0.0615, -0.9981, 78.00,
	175.96, 249.12, -0.1277, -0.9918, 99.58,
	228.67, 284.31, -0.8207, 0.5714, 78.00,
	210.59, 290.95, 0.2943, 0.9557, 78.00,
])


static func hero_bare_walk(slot: int) -> Texture2D:
	return HERO_BARE[clampi(slot, 0, 7)]


static func hero_bare_swing(hit: int, frame: int) -> Texture2D:
	var index := clampi(hit, 0, 2) * 4 + clampi(frame, 0, 3)
	return HERO_BARE_SWING[index]


static func hero_frame(index: int) -> Texture2D:
	var at := clampi(index, 0, 19)
	if at < 8:
		return HERO_ART[at]
	return HERO_SWING[at - 8]


static func hero_bare_frame(index: int) -> Texture2D:
	return hero_cloth_frame("plain", index, true)


const HERO_SHEET = [
	preload("res://art/hero/sheet/f0.png"),
	preload("res://art/hero/sheet/f1.png"),
	preload("res://art/hero/sheet/f2.png"),
	preload("res://art/hero/sheet/f3.png"),
	preload("res://art/hero/sheet/f4.png"),
	preload("res://art/hero/sheet/f5.png"),
	preload("res://art/hero/sheet/f6.png"),
	preload("res://art/hero/sheet/f7.png"),
]
const HERO_SHEET_SWING = [
	preload("res://art/hero/sheet/s00.png"),
	preload("res://art/hero/sheet/s01.png"),
	preload("res://art/hero/sheet/s02.png"),
	preload("res://art/hero/sheet/s03.png"),
	preload("res://art/hero/sheet/s10.png"),
	preload("res://art/hero/sheet/s11.png"),
	preload("res://art/hero/sheet/s12.png"),
	preload("res://art/hero/sheet/s13.png"),
	preload("res://art/hero/sheet/s20.png"),
	preload("res://art/hero/sheet/s21.png"),
	preload("res://art/hero/sheet/s22.png"),
	preload("res://art/hero/sheet/s23.png"),
]
const HERO_SHEET_BARE = [
	preload("res://art/hero/sheet/bare/f0.png"),
	preload("res://art/hero/sheet/bare/f1.png"),
	preload("res://art/hero/sheet/bare/f2.png"),
	preload("res://art/hero/sheet/bare/f3.png"),
	preload("res://art/hero/sheet/bare/f4.png"),
	preload("res://art/hero/sheet/bare/f5.png"),
	preload("res://art/hero/sheet/bare/f6.png"),
	preload("res://art/hero/sheet/bare/f7.png"),
]
const HERO_SHEET_BARE_SWING = [
	preload("res://art/hero/sheet/bare/s00.png"),
	preload("res://art/hero/sheet/bare/s01.png"),
	preload("res://art/hero/sheet/bare/s02.png"),
	preload("res://art/hero/sheet/bare/s03.png"),
	preload("res://art/hero/sheet/bare/s10.png"),
	preload("res://art/hero/sheet/bare/s11.png"),
	preload("res://art/hero/sheet/bare/s12.png"),
	preload("res://art/hero/sheet/bare/s13.png"),
	preload("res://art/hero/sheet/bare/s20.png"),
	preload("res://art/hero/sheet/bare/s21.png"),
	preload("res://art/hero/sheet/bare/s22.png"),
	preload("res://art/hero/sheet/bare/s23.png"),
]
const HERO_SCHOOL = [
	preload("res://art/hero/school/f0.png"),
	preload("res://art/hero/school/f1.png"),
	preload("res://art/hero/school/f2.png"),
	preload("res://art/hero/school/f3.png"),
	preload("res://art/hero/school/f4.png"),
	preload("res://art/hero/school/f5.png"),
	preload("res://art/hero/school/f6.png"),
	preload("res://art/hero/school/f7.png"),
]
const HERO_SCHOOL_SWING = [
	preload("res://art/hero/school/s00.png"),
	preload("res://art/hero/school/s01.png"),
	preload("res://art/hero/school/s02.png"),
	preload("res://art/hero/school/s03.png"),
	preload("res://art/hero/school/s10.png"),
	preload("res://art/hero/school/s11.png"),
	preload("res://art/hero/school/s12.png"),
	preload("res://art/hero/school/s13.png"),
	preload("res://art/hero/school/s20.png"),
	preload("res://art/hero/school/s21.png"),
	preload("res://art/hero/school/s22.png"),
	preload("res://art/hero/school/s23.png"),
]
const HERO_SCHOOL_BARE = [
	preload("res://art/hero/school/bare/f0.png"),
	preload("res://art/hero/school/bare/f1.png"),
	preload("res://art/hero/school/bare/f2.png"),
	preload("res://art/hero/school/bare/f3.png"),
	preload("res://art/hero/school/bare/f4.png"),
	preload("res://art/hero/school/bare/f5.png"),
	preload("res://art/hero/school/bare/f6.png"),
	preload("res://art/hero/school/bare/f7.png"),
]
const HERO_SCHOOL_BARE_SWING = [
	preload("res://art/hero/school/bare/s00.png"),
	preload("res://art/hero/school/bare/s01.png"),
	preload("res://art/hero/school/bare/s02.png"),
	preload("res://art/hero/school/bare/s03.png"),
	preload("res://art/hero/school/bare/s10.png"),
	preload("res://art/hero/school/bare/s11.png"),
	preload("res://art/hero/school/bare/s12.png"),
	preload("res://art/hero/school/bare/s13.png"),
	preload("res://art/hero/school/bare/s20.png"),
	preload("res://art/hero/school/bare/s21.png"),
	preload("res://art/hero/school/bare/s22.png"),
	preload("res://art/hero/school/bare/s23.png"),
]
const HERO_NIGHT = [
	preload("res://art/hero/night/f0.png"),
	preload("res://art/hero/night/f1.png"),
	preload("res://art/hero/night/f2.png"),
	preload("res://art/hero/night/f3.png"),
	preload("res://art/hero/night/f4.png"),
	preload("res://art/hero/night/f5.png"),
	preload("res://art/hero/night/f6.png"),
	preload("res://art/hero/night/f7.png"),
]
const HERO_NIGHT_SWING = [
	preload("res://art/hero/night/s00.png"),
	preload("res://art/hero/night/s01.png"),
	preload("res://art/hero/night/s02.png"),
	preload("res://art/hero/night/s03.png"),
	preload("res://art/hero/night/s10.png"),
	preload("res://art/hero/night/s11.png"),
	preload("res://art/hero/night/s12.png"),
	preload("res://art/hero/night/s13.png"),
	preload("res://art/hero/night/s20.png"),
	preload("res://art/hero/night/s21.png"),
	preload("res://art/hero/night/s22.png"),
	preload("res://art/hero/night/s23.png"),
]
const HERO_NIGHT_BARE = [
	preload("res://art/hero/night/bare/f0.png"),
	preload("res://art/hero/night/bare/f1.png"),
	preload("res://art/hero/night/bare/f2.png"),
	preload("res://art/hero/night/bare/f3.png"),
	preload("res://art/hero/night/bare/f4.png"),
	preload("res://art/hero/night/bare/f5.png"),
	preload("res://art/hero/night/bare/f6.png"),
	preload("res://art/hero/night/bare/f7.png"),
]
const HERO_NIGHT_BARE_SWING = [
	preload("res://art/hero/night/bare/s00.png"),
	preload("res://art/hero/night/bare/s01.png"),
	preload("res://art/hero/night/bare/s02.png"),
	preload("res://art/hero/night/bare/s03.png"),
	preload("res://art/hero/night/bare/s10.png"),
	preload("res://art/hero/night/bare/s11.png"),
	preload("res://art/hero/night/bare/s12.png"),
	preload("res://art/hero/night/bare/s13.png"),
	preload("res://art/hero/night/bare/s20.png"),
	preload("res://art/hero/night/bare/s21.png"),
	preload("res://art/hero/night/bare/s22.png"),
	preload("res://art/hero/night/bare/s23.png"),
]


static func hero_cloth_frame(cloth: String, index: int, bare: bool) -> Texture2D:
	var at := clampi(index, 0, 19)
	if cloth == "sheet":
		if bare:
			return HERO_SHEET_BARE[at] if at < 8 else HERO_SHEET_BARE_SWING[at - 8]
		return HERO_SHEET[at] if at < 8 else HERO_SHEET_SWING[at - 8]
	if cloth == "school":
		if bare:
			return HERO_SCHOOL_BARE[at] if at < 8 else HERO_SCHOOL_BARE_SWING[at - 8]
		return HERO_SCHOOL[at] if at < 8 else HERO_SCHOOL_SWING[at - 8]
	if cloth == "night":
		if bare:
			return HERO_NIGHT_BARE[at] if at < 8 else HERO_NIGHT_BARE_SWING[at - 8]
		return HERO_NIGHT[at] if at < 8 else HERO_NIGHT_SWING[at - 8]
	if bare:
		return HERO_BARE[at] if at < 8 else HERO_BARE_SWING[at - 8]
	return HERO_ART[at] if at < 8 else HERO_SWING[at - 8]


static var HERO_BACK := PackedFloat32Array([
	179.4, 244.1, 168.1, 253.8, 171.3, 250.6, 162.1, 244.7,
	196.8, 253.6, 130.4, 251.9, 186.6, 263.1, 118.4, 243.4,
	178.0, 250.6, 181.5, 249.4, 182.8, 253.6, 177.3, 249.6,
	182.7, 268.6, 183.9, 241.3, 185.4, 251.9, 186.9, 228.4,
	174.1, 252.6, 166.6, 263.1, 172.5, 246.2, 172.4, 243.4,
])


static func hero_back(index: int) -> Vector2:
	var at := clampi(index, 0, 19) * 2
	return Vector2(HERO_BACK[at], HERO_BACK[at + 1])


static func hero_grip(index: int) -> Dictionary:
	var at := clampi(index, 0, 19) * 5
	return {
		"at": Vector2(HERO_HAND[at], HERO_HAND[at + 1]),
		"dir": Vector2(HERO_HAND[at + 2], HERO_HAND[at + 3]),
		"reach": HERO_HAND[at + 4],
	}


static func gear_reach(family: String, _grip_reach: float) -> float:
	# Distance from the fist to the top of the weapon art, in the same
	# pixels as the hero frame. The grip stays in the fist.
	if family == "bow":
		return 56.0
	if family == "wand":
		return 73.0
	return 85.0


static func gear_pose(family: String, along: float) -> Vector2:
	# x is the attack progress passed through to the aim (-1 at rest).
	# y stays 0 so the grip is not lifted out of the fist.
	if family == "" or along < 0.0:
		return Vector2(-1.0, 0.0)
	return Vector2(along, 0.0)


static func _hold_pivot(family: String) -> Vector2:
	# Measured on the painted art. The sword gem, the wand shaft, and
	# the bow riser. Local -Y is the blade, the ornament, and the upper limb.
	if family == "sword":
		return Vector2(137.0, 763.0)
	if family == "wand":
		return Vector2(206.0, 800.0)
	return Vector2(214.0, 490.0)


static func _hold_aim(family: String, direction: Vector2, along: float) -> float:
	var arm := direction.angle()
	if family == "sword":
		return arm
	if family == "wand":
		var cock := 0.55
		if along >= 0.0:
			cock = lerpf(0.55, 0.10, clampf(along, 0.0, 1.0))
		return arm - cock
	# The bow stands in the fist, the same way the archer and the firebow
	# hold one: upright, curve toward the enemy, string toward the body.
	return -PI * 0.5


static func paint_equipped_weapon(ci: CanvasItem, family: String, element: String, hand: Vector2, direction: Vector2, reach: float, tilt: float = -1.0) -> void:
	var tex: Texture2D = null
	if family == "sword":
		tex = _blade_art(element)
	elif family == "wand":
		tex = _wand_art(element)
	elif family == "bow":
		tex = _bow_art(element)
	else:
		return
	if tex == null:
		return
	var pivot := _hold_pivot(family)
	var aim := _hold_aim(family, direction, tilt)
	var unit := reach / maxf(pivot.y, 1.0)
	var ang := aim + PI * 0.5
	var turn_c := cos(ang)
	var turn_s := sin(ang)
	var wide := float(tex.get_width())
	var tall := float(tex.get_height())
	# The painted bow has its string on the right of the picture. The archer
	# holds the curve toward the enemy, so that side is mirrored.
	var side := -1.0 if family == "bow" else 1.0
	if family == "bow":
		hand += Vector2(14.0 * reach / 56.0, 0.0)
	var locals: Array[Vector2] = [
		Vector2(-pivot.x * side, -pivot.y) * unit,
		Vector2((wide - pivot.x) * side, -pivot.y) * unit,
		Vector2((wide - pivot.x) * side, tall - pivot.y) * unit,
		Vector2(-pivot.x * side, tall - pivot.y) * unit,
	]
	var corners := PackedVector2Array()
	for local in locals:
		corners.append(hand + Vector2(local.x * turn_c - local.y * turn_s, local.x * turn_s + local.y * turn_c))
	var white := Color(1, 1, 1, 1)
	ci.draw_polygon(corners, PackedColorArray([white, white, white, white]), PackedVector2Array([
		Vector2(0, 0), Vector2(1, 0), Vector2(1, 1), Vector2(0, 1)
	]), tex)


# The hilt of each painted frame. The hand closes there while the
# crystal grows, then the slash frames play for the seven seconds.
static var ICE_CAST_GRIP: PackedVector2Array = PackedVector2Array([
	Vector2(33.1, 156.6), Vector2(48.2, 210.9), Vector2(104.0, 224.2), Vector2(112.8, 274.4),
])
static var ICE_SLASH_GRIP: PackedVector2Array = PackedVector2Array([
	Vector2(146.1, 41.5), Vector2(134.4, 249.3), Vector2(114.6, 285.1),
])


static func paint_ice_skill(ci: CanvasItem, hand: Vector2, direction: Vector2, phase: String, along: float) -> void:
	var tex: Texture2D = ICE_CAST_3
	var grip := ICE_CAST_GRIP[3]
	var ang := 0.0
	var unit := 500.0 / float(ICE_CAST_3.get_height())
	if phase == "cast":
		var at := clampi(int(clampf(along, 0.0, 0.999) * 4.0), 0, 3)
		var frames: Array[Texture2D] = [ICE_CAST_0, ICE_CAST_1, ICE_CAST_2, ICE_CAST_3]
		var grown: Array[float] = [140.0, 240.0, 360.0, 500.0]
		tex = frames[at]
		grip = ICE_CAST_GRIP[at]
		unit = grown[at] / float(tex.get_height())
	elif phase == "slash":
		var at := clampi(int(clampf(along, 0.0, 0.999) * 3.0), 0, 2)
		var frames: Array[Texture2D] = [ICE_SLASH_0, ICE_SLASH_1, ICE_SLASH_2]
		var wide: Array[float] = [420.0, 540.0, 620.0]
		tex = frames[at]
		grip = ICE_SLASH_GRIP[at]
		unit = wide[at] / float(tex.get_width())
		if direction.length() > 0.2:
			ang = direction.angle()
	var turn_c := cos(ang)
	var turn_s := sin(ang)
	var locals: Array[Vector2] = [
		Vector2(-grip.x, -grip.y) * unit,
		Vector2(float(tex.get_width()) - grip.x, -grip.y) * unit,
		Vector2(float(tex.get_width()) - grip.x, float(tex.get_height()) - grip.y) * unit,
		Vector2(-grip.x, float(tex.get_height()) - grip.y) * unit,
	]
	var corners := PackedVector2Array()
	for local in locals:
		corners.append(hand + Vector2(local.x * turn_c - local.y * turn_s, local.x * turn_s + local.y * turn_c))
	var white := Color(1, 1, 1, 1)
	ci.draw_polygon(corners, PackedColorArray([white, white, white, white]), PackedVector2Array([
		Vector2(0, 0), Vector2(1, 0), Vector2(1, 1), Vector2(0, 1)
	]), tex)


static func _fire_fit(tex: Texture2D, wide: float, cap: float) -> Vector2:
	var tall := wide * float(tex.get_height()) / maxf(1.0, float(tex.get_width()))
	if tall > cap:
		wide *= cap / tall
		tall = cap
	return Vector2(wide, tall)


static func paint_dash_cast(ci: CanvasItem, at: Vector2, along: float, side: int) -> void:
	var frame := clampi(int(maxf(0.0, along) * 10.0), 0, 3)
	var wides: Array[float] = [120.0, 180.0, 230.0, 270.0]
	var tex: Texture2D = FIRE_DASH_CAST[frame]
	var fit := _fire_fit(tex, wides[frame], 220.0)
	var dir := 1.0 if side == 0 else -1.0
	ci.draw_set_transform(at, 0.0, Vector2(dir, 1.0))
	ci.draw_texture_rect(tex, Rect2(-18.0, -fit.y + 16.0, fit.x, fit.y), false)
	ci.draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)


static func paint_dash_streak(ci: CanvasItem, at: Vector2, along: float, side: int) -> void:
	var step := int(maxf(0.0, along) * 10.0)
	var frame := step if step < 4 else 1
	var wides: Array[float] = [200.0, 320.0, 380.0, 300.0]
	var tex: Texture2D = FIRE_DASH[frame]
	var fit := _fire_fit(tex, wides[frame], 150.0)
	var dir := 1.0 if side == 0 else -1.0
	ci.draw_set_transform(at, 0.0, Vector2(dir, 1.0))
	ci.draw_texture_rect(tex, Rect2(-24.0, -fit.y + 18.0, fit.x, fit.y), false)
	ci.draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)


static func paint_dash_path(ci: CanvasItem, patch: Dictionary) -> void:
	var age := float(patch.get("age", 0.0))
	var tex: Texture2D = FIRE_DASH_PATH[int(fposmod(age * 10.0, 4.0))]
	var x0 := float(patch.get("x0", 0.0))
	var x1 := float(patch.get("x1", 0.0))
	var y := float(patch.get("y", 0.0))
	var span := maxf(70.0, absf(x1 - x0))
	var low := 72.0
	ci.draw_texture_rect(tex, Rect2(minf(x0, x1), y - low + 16.0, span, low), false)


const RONIN_ART = [
	preload("res://art/ronin/f0.png"),
	preload("res://art/ronin/f1.png"),
	preload("res://art/ronin/f2.png"),
	preload("res://art/ronin/f1.png"),
	preload("res://art/ronin/a0.png"),
	preload("res://art/ronin/a1.png"),
	preload("res://art/ronin/b1.png"),
	preload("res://art/ronin/c2.png"),
]


static func _people_tex(paint: String) -> Texture2D:
	var found: Variant = PEOPLE.get(paint, null)
	if found is Texture2D:
		return found
	return null


static func person_anim(paint: String) -> Texture2D:
	var found: Variant = PEOPLE_ANIM.get(paint, null)
	if found is Texture2D:
		return found
	return null


# Four walk photos, then six strike photos. A live attack samples all six.
# The baked sheet only has four strike slots, so those land on the windup,
# the reach, the hit, and the recovery.
static func person_region(phase: String, beat: int, along: float, clock: float, slot: int, paint: String = "") -> Rect2:
	var col := 0
	var row := 0
	# Suicide and the healer have eight strike photos. Everyone else has six.
	var strikes := 8 if paint == "suicide" or paint == "heal" else 6
	if phase == "act" or slot >= 4:
		row = 1
		if slot >= 4 and slot <= 7:
			var hit_at: Array = [0, 1, 3, 4]
			col = int(hit_at[clampi(slot - 4, 0, 3)])
			if strikes > 6:
				col = clampi(int(float(slot - 4) / 3.0 * float(strikes - 1)), 0, strikes - 1)
		else:
			var u := clampf((float(clampi(beat, 0, 3)) + clampf(along, 0.0, 1.0)) / 4.0, 0.0, 0.999)
			# The swing opens and closes on the standing photo.
			if u < 0.08 or u >= 0.86:
				return Rect2(0, 0, 460, 380)
			col = clampi(int((u - 0.08) / 0.78 * float(strikes)), 0, strikes - 1)
	elif phase == "march":
		var stride := fposmod(clock * 8.0, TAU) / TAU
		col = clampi(int(stride * 4.0), 0, 3)
	elif slot >= 0:
		col = clampi(slot, 0, 3)
	return Rect2(col * 460, row * 380, 460, 380)


static func _paint_people(ci: CanvasItem, paint: String, pose: Dictionary) -> void:
	var lift := 36.0 if paint == "crow" or paint == "moth" else 0.0
	var tex := person_anim(paint)
	var region := Rect2(0, 0, 460, 380)
	if tex == null:
		tex = _people_tex(paint)
		if tex == null:
			return
		region = Rect2(0, 0, tex.get_width(), tex.get_height())
	else:
		region = person_region(str(pose.get("phase", "idle")), int(pose.get("beat", 0)), float(pose.get("t", 0.0)), float(pose.get("clock", 0.0)), int(pose.get("slot", -1)), paint)
	var dest_h := 168.0 * (COW_FIT if paint == "cow" else 1.0)
	var dest_w := dest_h * region.size.x / region.size.y
	var feet := Vector2(190.0, 345.0) * (dest_h / 380.0)
	var origin := Vector2(0.0, 18.0 - lift) - feet
	ci.draw_texture_rect_region(tex, Rect2(origin, Vector2(dest_w, dest_h)), region)


static func _paint_ronin_art(ci: CanvasItem, slot: int) -> void:
	var tex: Texture2D = RONIN_ART[clampi(slot, 0, 7)]
	var dest_h := 168.0
	var dest_w := dest_h * float(tex.get_width()) / float(tex.get_height())
	var feet := Vector2(190.0, 345.0) * (dest_h / 380.0)
	var origin := Vector2(0.0, 18.0) - feet
	ci.draw_texture_rect(tex, Rect2(origin, Vector2(dest_w, dest_h)), false)


static func _bow_hand_slot(slot: int) -> int:
	# The fist on frames 0 and 3 rests against the hip. A bow there is
	# stuck through the body, so those steps use the forward hand.
	var at := clampi(slot, 0, 7)
	if at == 0 or at == 3 or at >= 4:
		return 2
	return at


static func _sword_slot(pose: Dictionary, phase: String, beat: int, clock: float) -> int:
	var given := int(pose.get("slot", -1))
	if given >= 0:
		return clampi(given, 0, 7)
	if phase == "act":
		return 4 + clampi(beat, 0, 3)
	if phase == "march":
		var stride := fposmod(clock * 8.0, TAU) / TAU
		return clampi(int(stride * 4.0), 0, 3)
	return 0


static func _hero_art_place(tex: Texture2D) -> Rect2:
	var dest_h := 168.0
	var dest_w := dest_h * float(tex.get_width()) / float(tex.get_height())
	var feet := Vector2(190.0, 346.0) * (dest_h / 380.0)
	var origin := Vector2(0.0, 18.0) - feet
	return Rect2(origin, Vector2(dest_w, dest_h))


const PlainModel = preload("res://scripts/plain_model.gd")
const PLAIN_WALK: Texture2D = preload("res://art/hero/plain/walk.png")
const PLAIN_FIGHT: Texture2D = preload("res://art/hero/plain/fight.png")
const NIGHT_COAT: Texture2D = preload("res://art/hero/night/coat.png")
const NIGHT_COAT_BARE: Texture2D = preload("res://art/hero/night/coat_bare.png")
const PLAIN_ACT: Texture2D = preload("res://art/hero/plain/act.png")
const SCHOOL_ACT: Texture2D = preload("res://art/hero/school/act.png")
const SCHOOL_MOVE: Texture2D = preload("res://art/hero/school/move.png")
const PLAIN_MOVE: Texture2D = preload("res://art/hero/plain/move.png")
const SHEET_ACT: Texture2D = preload("res://art/hero/sheet/act.png")


static func paint_plain_hero(ci: CanvasItem, phase: String, clock: float, act_u: float, attack: String, swing: int, family: String, element: String, origin: Vector2, view: float, ice_phase: String, ice_t: float) -> void:
	var foot := origin + Vector2(190.0, 346.0) * view
	_ellipse(ci, foot + Vector2(0.0, 3.0 * view), 18.0 * view, 4.2 * view, Color(0, 0, 0, 0.28))
	if phase == "march":
		_paint_plain_walk(ci, foot, clock, view)
		return
	if phase == "act" and (attack == "sword" or attack == "bow" or attack == "wand") and ice_phase == "":
		var struck := action_cell(act_u, attack, swing)
		var grip := action_grip("plain", struck.x, struck.y)
		var item := {"family": family, "element": element}
		_paint_sheet_cell(ci, PLAIN_ACT, struck, grip, item)
		return
	var pose := PlainModel.pose_of(phase, clock, act_u, attack, swing, family)
	PlainModel.paint_under(ci, pose, origin, view)
	var grip: Dictionary = PlainModel.fist_of(pose, origin, view)
	var at: Vector2 = grip["at"]
	var direction: Vector2 = grip["dir"]
	if ice_phase != "":
		paint_ice_skill(ci, at, direction, ice_phase, ice_t)
	elif family == "sword" or family == "wand" or family == "bow":
		var along := -1.0
		if attack == family:
			along = clampf(act_u, 0.0, 1.0)
		var span := float(grip.get("span", 1.0))
		if family == "bow":
			span = float(grip.get("up_span", 1.0))
		var reach := gear_reach(family, 0.0) * view * span
		paint_equipped_weapon(ci, family, element, at, direction, reach, along)
	PlainModel.paint_hands(ci, pose, origin, view)


static func _paint_plain_walk(ci: CanvasItem, foot: Vector2, clock: float, view: float) -> void:
	# The sheet faces left. The cell is pinned on its foot point and flipped
	# so he walks toward the enemy, the same way the rest of the skin faces.
	var frame := int(fposmod(clock * 12.25, 25.0))
	var col := frame % 5
	var row := int(frame / 5.0)
	var scale := view * (163.0 / 230.0)
	var cell := 256.0 * scale
	var pivot := Vector2(128.0, 245.76) * scale
	var corner := foot - pivot
	var u0 := float(col) / 5.0
	var v0 := float(row) / 5.0
	var du := 0.2
	var corners := PackedVector2Array([
		corner,
		corner + Vector2(cell, 0.0),
		corner + Vector2(cell, cell),
		corner + Vector2(0.0, cell),
	])
	var uvs := PackedVector2Array([
		Vector2(u0 + du, v0),
		Vector2(u0, v0),
		Vector2(u0, v0 + du),
		Vector2(u0 + du, v0 + du),
	])
	var white := Color(1, 1, 1, 1)
	ci.draw_polygon(corners, PackedColorArray([white, white, white, white]), uvs, PLAIN_WALK)


static func _paint_plain_fight(ci: CanvasItem, foot: Vector2, act_u: float, swing: int, view: float) -> void:
	# Same kind of sheet as the walk: one row is one strike, four pictures,
	# played once across this swing. The sheet faces left and is flipped
	# so the cut goes toward the enemy.
	var col := mini(3, int(clampf(act_u, 0.0, 0.999) * 4.0))
	var row := clampi(swing, 0, 2)
	var scale := view * (163.0 / 162.0)
	var cell := 320.0 * scale
	var pivot := Vector2(200.0, 292.0) * scale
	var corner := foot - pivot
	var u0 := float(col) / 4.0
	var v0 := float(row) / 3.0
	var du := 0.25
	var dv := 1.0 / 3.0
	var corners := PackedVector2Array([
		corner,
		corner + Vector2(cell, 0.0),
		corner + Vector2(cell, cell),
		corner + Vector2(0.0, cell),
	])
	var uvs := PackedVector2Array([
		Vector2(u0 + du, v0),
		Vector2(u0, v0),
		Vector2(u0, v0 + dv),
		Vector2(u0 + du, v0 + dv),
	])
	var white := Color(1, 1, 1, 1)
	ci.draw_polygon(corners, PackedColorArray([white, white, white, white]), uvs, PLAIN_FIGHT)


# One grip per night-coat cell: hand x, hand y, and the weapon axis.
# Rows follow the sheet. The bow stands upright, so its axis is unused.
static var NIGHT_GRIP := PackedFloat32Array([
	154.0, 272.0, -0.3554, -0.9347, 155.0, 272.0, -0.3807, -0.9247, 156.0, 271.0, -0.3760, -0.9266, 156.0, 271.0, -0.3599, -0.9330,
	250.2, 281.0, 0.0000, -1.0000, 253.7, 261.0, 0.0000, -1.0000, 238.7, 301.8, 0.0000, -1.0000, 253.6, 261.7, 0.0000, -1.0000,
	214.0, 279.0, 0.4903, -0.8716, 211.0, 277.0, 0.4930, -0.8700, 214.0, 279.0, 0.4903, -0.8716, 211.0, 277.0, 0.4930, -0.8700,
	167.0, 224.0, -0.4119, 0.9112, 111.0, 262.0, 0.8708, -0.4916, 289.0, 260.0, 0.9975, 0.0712, 110.0, 277.0, 0.8559, 0.5171,
	258.0, 269.0, 0.0434, 0.9991, 234.0, 277.0, 0.7198, -0.6941, 193.0, 240.0, 0.4027, -0.9153, 240.0, 283.0, 0.7223, -0.6916,
	219.0, 260.0, 0.3690, -0.9294, 136.0, 296.0, 0.8524, 0.5228, 269.0, 275.0, -0.1833, 0.9831, 268.0, 273.0, -0.0392, 0.9992,
	178.0, 284.0, -0.8367, -0.5477, 203.0, 260.0, 0.9998, 0.0179, 241.0, 271.0, 0.9892, 0.1465, 204.0, 257.0, 0.9883, 0.1527,
	166.0, 277.0, -0.4685, -0.8835, 272.0, 256.0, 0.7465, -0.6654, 275.0, 279.0, 0.8381, 0.5455, 254.0, 277.0, 0.9596, -0.2815,
	247.0, 282.0, 0.0000, -1.0000, 250.3, 261.8, 0.0000, -1.0000, 246.7, 261.4, 0.0000, -1.0000, 246.2, 280.9, 0.0000, -1.0000,
	219.0, 253.0, -0.2490, 0.9685, 233.0, 259.0, 0.4668, -0.8844, 228.0, 268.0, 0.8396, -0.5433, 231.0, 298.0, -0.5433, 0.8396,
])


static func night_grip(col: int, row: int) -> Dictionary:
	var i := (clampi(row, 0, 9) * 4 + clampi(col, 0, 3)) * 4
	return {
		"at": Vector2(NIGHT_GRIP[i], NIGHT_GRIP[i + 1]),
		"dir": Vector2(NIGHT_GRIP[i + 2], NIGHT_GRIP[i + 3]),
		"reach": 0.0,
	}


static func night_coat_cell(phase: String, clock: float, act_u: float, family: String, swing: int) -> Vector2i:
	# Rows: sword walk, bow walk, wand walk, five sword strikes, bow shot, wand cast.
	var col := 0
	var row := 0
	if phase == "act" and family == "sword":
		row = 3 + clampi(swing, 0, 4)
		col = mini(3, int(clampf(act_u, 0.0, 0.999) * 4.0))
	elif phase == "act" and family == "bow":
		row = 8
		col = mini(3, int(clampf(act_u, 0.0, 0.999) * 4.0))
	elif phase == "act" and family == "wand":
		row = 9
		col = mini(3, int(clampf(act_u, 0.0, 0.999) * 4.0))
	else:
		if family == "bow":
			row = 1
		elif family == "wand":
			row = 2
		else:
			row = 0
		if phase == "march":
			var stride := fposmod(clock * 8.0, TAU) / TAU
			col = clampi(int(stride * 4.0), 0, 3)
	return Vector2i(col, row)


static func _night_portrait(item: Dictionary) -> bool:
	# Empty hands and the fire sword keep the portrait. Every other weapon
	# of the same type is drawn on the bare pose.
	if item.is_empty():
		return true
	return str(item.get("family", "")) == "sword" and str(item.get("element", "")) == "fire"


static func _paint_night_coat(ci: CanvasItem, phase: String, clock: float, act_u: float, family: String, swing: int, item: Dictionary) -> void:
	var cell := night_coat_cell(phase, clock, act_u, family, swing)
	var dest_h := 168.0
	var dest_w := dest_h * (460.0 / 380.0)
	var feet := Vector2(190.0, 346.0) * (dest_h / 380.0)
	var origin := Vector2(0.0, 18.0) - feet
	var place := Rect2(origin, Vector2(dest_w, dest_h))
	var src := Rect2(float(cell.x) * 460.0, float(cell.y) * 380.0, 460.0, 380.0)
	var portrait := _night_portrait(item)
	var sheet: Texture2D = NIGHT_COAT if portrait else NIGHT_COAT_BARE
	ci.draw_texture_rect_region(sheet, place, src)
	if portrait or family == "":
		return
	var grip := night_grip(cell.x, cell.y)
	var px := dest_h / 380.0
	var hand: Vector2 = place.position + grip["at"] * px
	paint_equipped_weapon(ci, family, str(item.get("element", "")), hand, grip["dir"], gear_reach(family, 0.0) * px, -1.0)


# An action sheet: one painted row per strike, four frames, feet pinned.
# The paper doll draws the worn weapon on the empty hand.
static var PLAIN_ACT_GRIP := PackedFloat32Array([
	276.0, 269.0, 0.9998, 0.0068, 277.0, 271.0, 0.9983, 0.0205, 276.0, 270.0, 0.9983, 0.0204, 281.0, 265.0, 0.9986, -0.0536,
	244.0, 306.0, 0.5107, 0.3009, 265.0, 244.0, 0.8812, -0.4728, 253.0, 296.0, 0.7270, 0.2403, 270.0, 281.0, 0.9670, 0.0891,
	235.0, 303.0, 0.3882, 0.9216, 250.0, 305.0, 0.3634, 0.9316, 281.0, 269.0, 1.0000, 0.0000, 280.0, 270.0, 0.9998, 0.0074,
	237.0, 270.0, 0.0000, -1.0000, 277.0, 269.0, 0.0000, -1.0000, 276.0, 269.0, 0.0000, -1.0000, 277.0, 270.0, 0.0000, -1.0000,
	228.0, 305.0, 0.2855, 0.9584, 260.0, 252.0, 0.9364, -0.3511, 259.0, 255.0, 0.9571, -0.2896, 265.0, 268.0, 0.9997, 0.0225,
])
static var SCHOOL_ACT_GRIP := PackedFloat32Array([
	286.0, 272.0, 0.9953, 0.0340, 287.0, 271.0, 0.9970, 0.0269, 285.0, 272.0, 0.9930, 0.0414, 294.0, 266.0, 0.9999, -0.0166,
	269.0, 279.0, 0.9362, 0.1231, 181.0, 222.0, -0.7847, -0.6199, 267.0, 280.0, 0.9114, 0.1440, 292.0, 266.0, 0.9999, 0.0060,
	236.0, 292.0, 0.5064, 0.3018, 259.0, 268.0, 1.0000, 0.0000, 304.0, 270.0, 0.9998, -0.0203, 318.0, 268.0, 0.9976, -0.0694,
	236.0, 283.0, 0.0000, -1.0000, 286.0, 272.0, 0.0000, -1.0000, 283.0, 275.0, 0.0000, -1.0000, 286.0, 270.0, 0.0000, -1.0000,
	244.0, 306.0, 0.2579, 0.9662, 274.0, 265.0, 1.0000, 0.0000, 283.0, 265.0, 0.9951, -0.0988, 286.0, 264.0, 0.9993, -0.0379,
])
static var SHEET_ACT_GRIP := PackedFloat32Array([
	221.0, 298.0, 0.0290, 0.9996, 227.0, 298.0, -0.0225, 0.9997, 265.0, 272.0, 0.9522, 0.1069, 276.0, 272.0, 0.9472, 0.1123,
	238.0, 297.0, 0.4124, 0.9110, 273.0, 236.0, 0.9075, -0.4200, 262.0, 271.0, 0.9529, 0.1062, 301.0, 271.0, 0.9883, 0.0534,
	251.0, 280.0, 0.7945, 0.2125, 269.0, 280.0, 0.7775, 0.2201, 283.0, 271.0, 0.9858, 0.0588, 288.0, 273.0, 0.9714, 0.0832,
	239.0, 286.0, 0.0000, -1.0000, 264.0, 266.0, 0.0000, -1.0000, 265.0, 271.0, 0.0000, -1.0000, 273.0, 271.0, 0.0000, -1.0000,
	237.0, 297.0, 0.3919, 0.9200, 272.0, 245.0, 0.9655, -0.2603, 265.0, 268.0, 0.9850, 0.1727, 276.0, 269.0, 0.9761, 0.2172,
])
static var SCHOOL_MOVE_GRIP := PackedFloat32Array([
	244.0, 285.0, 0.7983, 0.2108, 244.0, 283.0, 0.7896, 0.2148, 245.0, 286.0, 0.7337, 0.2378, 242.0, 286.0, 0.7438, 0.2339,
])


static func action_tex(cloth: String) -> Texture2D:
	if cloth == "school":
		return SCHOOL_ACT
	if cloth == "sheet":
		return SHEET_ACT
	return PLAIN_ACT


static func action_cell(act_u: float, family: String, swing: int) -> Vector2i:
	# Rows: three sword strikes, the bow shot, the wand cast.
	var row := 4
	if family == "sword":
		row = clampi(swing, 0, 2)
	elif family == "bow":
		row = 3
	var col := mini(3, int(clampf(act_u, 0.0, 0.999) * 4.0))
	return Vector2i(col, row)


static func action_grip(cloth: String, col: int, row: int) -> Dictionary:
	var table := PLAIN_ACT_GRIP
	if cloth == "school":
		table = SCHOOL_ACT_GRIP
	elif cloth == "sheet":
		table = SHEET_ACT_GRIP
	var i := (clampi(row, 0, 4) * 4 + clampi(col, 0, 3)) * 4
	return {
		"at": Vector2(table[i], table[i + 1]),
		"dir": Vector2(table[i + 2], table[i + 3]),
		"reach": 0.0,
	}


static var PLAIN_MOVE_GRIP := PackedFloat32Array([
	238.0, 302.0, 0.4030, 0.9152, 242.0, 301.0, 0.4904, 0.8715, 242.0, 300.0, 0.4842, 0.8750, 240.0, 301.0, 0.4241, 0.9056,
])


static func school_move_grip(col: int) -> Dictionary:
	var i := clampi(col, 0, 3) * 4
	return {
		"at": Vector2(SCHOOL_MOVE_GRIP[i], SCHOOL_MOVE_GRIP[i + 1]),
		"dir": Vector2(SCHOOL_MOVE_GRIP[i + 2], SCHOOL_MOVE_GRIP[i + 3]),
		"reach": 0.0,
	}


static func plain_move_grip(col: int) -> Dictionary:
	var i := clampi(col, 0, 3) * 4
	return {
		"at": Vector2(PLAIN_MOVE_GRIP[i], PLAIN_MOVE_GRIP[i + 1]),
		"dir": Vector2(PLAIN_MOVE_GRIP[i + 2], PLAIN_MOVE_GRIP[i + 3]),
		"reach": 0.0,
	}


static func _paint_sheet_cell(ci: CanvasItem, tex: Texture2D, cell: Vector2i, grip: Dictionary, item: Dictionary) -> void:
	var dest_h := 168.0
	var dest_w := dest_h * (460.0 / 380.0)
	var feet := Vector2(190.0, 346.0) * (dest_h / 380.0)
	var origin := Vector2(0.0, 18.0) - feet
	var place := Rect2(origin, Vector2(dest_w, dest_h))
	var src := Rect2(float(cell.x) * 460.0, float(cell.y) * 380.0, 460.0, 380.0)
	ci.draw_texture_rect_region(tex, place, src)
	var family := str(item.get("family", ""))
	if family == "":
		return
	var px := dest_h / 380.0
	var hand: Vector2 = place.position + grip["at"] * px
	paint_equipped_weapon(ci, family, str(item.get("element", "")), hand, grip["dir"], gear_reach(family, 0.0) * px, -1.0)


static func _paint_hero_cloth(ci: CanvasItem, slot: int, cloth: String, bare: bool) -> void:
	var tex: Texture2D = hero_cloth_frame(cloth, slot, bare)
	ci.draw_texture_rect(tex, _hero_art_place(tex), false)


static func _paint_hero_art(ci: CanvasItem, slot: int) -> void:
	_paint_hero_cloth(ci, slot, "plain", false)


static func _paint_hero_bare(ci: CanvasItem, slot: int) -> void:
	_paint_hero_cloth(ci, slot, "plain", true)


static func _paint_hero_weapon(ci: CanvasItem, slot: int, item: Dictionary, cloth: String = "plain") -> void:
	var at_slot := clampi(slot, 0, 7)
	var grip: Dictionary = hero_grip(at_slot)
	var tex: Texture2D = hero_cloth_frame(cloth, at_slot, true)
	var place := _hero_art_place(tex)
	var px := place.size.y / 380.0
	var hand: Vector2 = place.position + grip["at"] * px
	var family := str(item.get("family", ""))
	var reach := gear_reach(family, float(grip["reach"]))
	var carry := gear_pose(family, -1.0)
	paint_equipped_weapon(ci, family, str(item.get("element", "")), hand, grip["dir"], reach * px, carry.x)
	_cover_hero_fist(ci, tex, grip["at"])


static func _paint_hero_back(ci: CanvasItem, slot: int, item: Dictionary) -> void:
	var place := _hero_art_place(HERO_BARE[0])
	var px := place.size.y / 380.0
	var at: Vector2 = place.position + hero_back(slot) * px
	var family := str(item.get("family", ""))
	var reach := 42.0 if family == "sword" else 30.0
	paint_equipped_weapon(ci, family, str(item.get("element", "")), at, Vector2(-0.18, -0.98), reach * px, -1.0)


static var _fist_stamps: Dictionary = {}


static func _cover_hero_fist(ci: CanvasItem, tex: Texture2D, hand: Vector2) -> void:
	# The weapon is drawn in front of the body. Put the glove back on top
	# of the grip so the fist closes around it.
	if tex == null:
		return
	var key := "%s:%d:%d" % [tex.resource_path, int(hand.x), int(hand.y)]
	var found: Variant = _fist_stamps.get(key, null)
	var stamp: Texture2D = found if found is Texture2D else null
	if stamp == null:
		var img := tex.get_image()
		if img == null:
			return
		var out := Image.create(img.get_width(), img.get_height(), true, Image.FORMAT_RGBA8)
		var rad := 18
		var x0 := int(hand.x) - rad
		var y0 := int(hand.y) - rad
		var x1 := int(hand.x) + rad
		var y1 := int(hand.y) + rad
		for y in range(y0, y1 + 1):
			for x in range(x0, x1 + 1):
				if x < 0 or y < 0 or x >= img.get_width() or y >= img.get_height():
					continue
				if Vector2(float(x), float(y)).distance_to(hand) > float(rad):
					continue
				var c := img.get_pixel(x, y)
				if not _fist_pixel(c):
					continue
				out.set_pixel(x, y, c)
		stamp = ImageTexture.create_from_image(out)
		_fist_stamps[key] = stamp
	ci.draw_texture_rect(stamp, _hero_art_place(tex), false)


static func _fist_pixel(c: Color) -> bool:
	if c.a < 0.45:
		return false
	var skin := c.r > 0.58 and c.g > 0.42 and c.b > 0.30 and c.r > c.b
	var leather := c.r > 0.26 and c.r < 0.80 and c.g > 0.08 and c.g < 0.48 and c.b < 0.34 and c.r > c.g + 0.06
	return skin or leather


static func _torso(ci: CanvasItem, chest: Vector2, cloth: Color, trim: Color, faction: String) -> void:
	_ellipse(ci, chest + Vector2(-6.2, 3.2), 11.2, 14.2, cloth.darkened(0.46))
	_ellipse(ci, chest + Vector2(0.4, 1.0), 8.6, 12.4, cloth)
	var front := cloth.lightened(0.22)
	if faction == "soldier":
		front = trim.darkened(0.05)
	_ellipse(ci, chest + Vector2(6.4, -1.4), 5.0, 8.4, front)
	if faction == "ninja":
		_ellipse(ci, chest + Vector2(1.2, 2.2), 4.8, 6.4, trim.darkened(0.08))
		_ellipse(ci, chest + Vector2(0.2, 0.6), 2.2, 2.4, trim.lightened(0.28))
		return
	_line(ci, chest + Vector2(-2.0, -7.0), chest + Vector2(7.0, 9.0), trim, 1.6)


static func _horns(ci: CanvasItem, at: Vector2, trim: Color) -> void:
	_line(ci, at + Vector2(-4.0, -2.0), at + Vector2(-9.0, -12.0), trim.darkened(0.15), 2.4)
	_line(ci, at + Vector2(3.0, -3.0), at + Vector2(9.0, -13.0), trim.darkened(0.15), 2.4)


static func _head(ci: CanvasItem, at: Vector2, skin: Color, cloth: Color, trim: Color, faction: String, weapon: String, phase: String, helm: String = "") -> void:
	if faction == "ninja":
		_ellipse(ci, at + Vector2(-4.0, 1.0), 8.2, 8.4, cloth.darkened(0.15))
		_ellipse(ci, at + Vector2(2.4, 0.2), 6.4, 7.0, cloth)
		_line(ci, at + Vector2(0.4, -1.2), at + Vector2(6.2, -1.0), trim, 2.2)
		if phase == "hurt" or phase == "fall":
			_line(ci, at + Vector2(1.2, -1.6), at + Vector2(5.4, -0.4), Color(0.9, 0.9, 0.85), 1.4)
		else:
			_dot(ci, at + Vector2(4.2, -1.6), 1.15, Color(0.95, 0.95, 0.9))
		if weapon == "axe":
			_line(ci, at + Vector2(-2.0, -6.0), at + Vector2(2.0, -2.0), cloth.lightened(0.1), 1.6)
		return
	if faction == "clan" or faction == "cursed":
		var mask := Color("161214") if faction == "clan" else Color("121614")
		var slit := Color("8e2430") if faction == "clan" else Color("3d5a32")
		var eye := Color("e23b3b") if faction == "clan" else Color("d6f5a8")
		_ellipse(ci, at + Vector2(-4.0, 1.0), 8.2, 8.4, cloth.darkened(0.28))
		_ellipse(ci, at + Vector2(2.4, 0.2), 6.4, 7.0, mask)
		_line(ci, at + Vector2(0.4, -1.2), at + Vector2(6.2, -1.0), slit, 2.2)
		if phase == "hurt" or phase == "fall":
			_line(ci, at + Vector2(1.2, -1.6), at + Vector2(5.4, -0.4), Color(0.9, 0.9, 0.85), 1.4)
		else:
			_dot(ci, at + Vector2(4.2, -1.6), 1.15, eye)
		if helm == "crest" or weapon == "polearm":
			_line(ci, at + Vector2(0.0, -6.0), at + Vector2(1.0, -16.0), trim, 2.4)
			_ellipse(ci, at + Vector2(1.0, -16.0), 3.2, 2.2, trim)
		return
	if helm == "bare":
		_ellipse(ci, at + Vector2(-1.0, -2.0), 7.6, 4.2, cloth.darkened(0.2))
		_ellipse(ci, at + Vector2(1.4, 1.6), 6.4, 6.2, skin)
		_dot(ci, at + Vector2(4.0, 0.4), 1.05, Color(0.12, 0.1, 0.08))
		return
	if helm == "hood":
		_ellipse(ci, at + Vector2(-1.2, -0.4), 8.2, 8.0, cloth.darkened(0.18))
		_ellipse(ci, at + Vector2(2.6, 2.2), 4.8, 4.4, skin)
		_dot(ci, at + Vector2(4.2, 1.2), 1.0, Color(0.12, 0.1, 0.08))
		return
	var helm_w := 8.4 if helm == "heavy" else 7.4
	var helm_h := 7.4 if helm == "heavy" else 6.6
	_ellipse(ci, at + Vector2(-1.0, -1.0), helm_w, helm_h, cloth.darkened(0.28))
	if helm == "kettle":
		_line(ci, at + Vector2(-8.0, 1.2), at + Vector2(9.0, 1.6), cloth.darkened(0.35), 2.2)
	_ellipse(ci, at + Vector2(2.2, 2.4), 4.2, 3.2, skin)
	_line(ci, at + Vector2(-1.0, -0.2), at + Vector2(6.4, 0.4), Color(0.1, 0.1, 0.08), 2.4)
	if helm == "crest" or weapon == "polearm":
		_line(ci, at + Vector2(0.0, -6.0), at + Vector2(1.0, -16.0), trim, 2.4)
		_ellipse(ci, at + Vector2(1.0, -16.0), 3.2, 2.2, trim)


static func _tool(ci: CanvasItem, cycle: String, phase: String, beat: int, t: float, chest: Vector2, rear: Vector2, front: Vector2, tip: Vector2, ground: float, trim: Color, cloth: Color, blade: Color = Color(0, 0, 0, 0)) -> void:
	var steel := trim.lightened(0.28)
	if blade.a > 0.01:
		steel = blade
	match cycle:
		"bow":
			_bow(ci, beat, t, front, rear, trim, cloth)
		"crossbow":
			_crossbow(ci, beat, t, chest, front, rear, trim)
		"shield":
			_buckler(ci, front, trim, cloth)
		"spear", "polearm":
			_shaft(ci, rear, tip, trim)
		"axe":
			_haft(ci, rear, tip, Color("c8b48a"), 3.2)
			_axe_head(ci, rear, tip, trim)
		"hammer":
			_haft(ci, rear, tip, Color("6b4a32"), 4.0)
			_box(ci, Rect2(tip.x - 8.0, tip.y - 6.0, 16.0, 12.0), trim.darkened(0.08))
		"bomb_dive", "bomb_throw":
			_ellipse(ci, tip, 6.6, 6.6, Color(0.1, 0.08, 0.08))
			_dot(ci, tip + Vector2(1.0, -2.0), 2.2, trim)
			_line(ci, tip + Vector2(2.0, -5.0), tip + Vector2(5.0, -10.0), Color("e7c07a"), 1.4)
		"staff":
			var gem := trim
			if blade.a > 0.01:
				gem = blade
			_staff(ci, beat, t, front, tip, ground, gem)
		"scroll":
			var paper := trim
			if blade.a > 0.01:
				paper = blade
			_scroll(ci, beat, rear, front, paper, cloth)
		"nodachi":
			_line(ci, rear, front, cloth.darkened(0.35), 3.6)
			_blade_to(ci, front, tip, steel, phase, beat, 3.4)
		"runner", "assassin", "horse":
			_blade_to(ci, front, tip, steel, phase, beat, 2.4 if cycle != "horse" else 3.0)
			if cycle == "horse" or cycle == "assassin":
				_line(ci, chest + Vector2(2.0, 10.0), chest + Vector2(12.0, 20.0), cloth.darkened(0.45), 2.6)
		"katana", "shortsword", "dagger":
			_line(ci, chest + Vector2(2.0, 10.0), chest + Vector2(12.0, 22.0), cloth.darkened(0.45), 3.0)
			_blade_to(ci, rear, tip, steel, phase, beat, 3.0 if cycle != "shortsword" else 2.5)
			_guard(ci, rear, tip, cloth.darkened(0.3))
		_:
			_blade_to(ci, rear, tip, steel, phase, beat, 3.0)


static func _bow(ci: CanvasItem, beat: int, t: float, front: Vector2, rear: Vector2, trim: Color, cloth: Color) -> void:
	_arc(ci, front, 14.0, -1.2, 1.2, 14, trim, 2.6)
	var top := front + Vector2(1.0, -14.0)
	var bot := front + Vector2(1.0, 14.0)
	var released := beat >= 3
	var string_at := front + Vector2(-2.0, 0.0)
	if beat >= 1 and not released:
		string_at = rear
	_line(ci, top, string_at, Color("f3e6c8"), 1.3)
	_line(ci, string_at, bot, Color("f3e6c8"), 1.3)
	if released:
		var fly := front + Vector2(lerpf(8.0, 32.0, t), -1.0)
		_line(ci, front + Vector2(6.0, -1.0), fly, Color(1, 0.97, 0.88, 0.85), 1.8)
		_point(ci, fly, front, trim)
		return
	var dir := Vector2(-8.0, -9.0)
	if beat == 1:
		dir = front - rear
	elif beat >= 2:
		dir = front - rear
	if dir.length() < 1.0:
		dir = Vector2(10.0, 0.0)
	dir = dir.normalized() * (12.0 if beat >= 1 else 9.0)
	_line(ci, rear - dir.normalized() * 3.0, rear + dir, cloth.lightened(0.35), 1.6)
	_point(ci, rear + dir, rear, trim)


static func _crossbow(ci: CanvasItem, beat: int, t: float, chest: Vector2, front: Vector2, rear: Vector2, trim: Color) -> void:
	_box(ci, Rect2(chest.x - 8.0, chest.y + 8.0, 8.0, 10.0), trim.darkened(0.35))
	var stock_back := front + Vector2(-16.0, 3.0)
	var stock_fore := front + Vector2(14.0, -2.0)
	_line(ci, stock_back, stock_fore, Color("6b4a32"), 4.2)
	var along := stock_fore - stock_back
	if along.length() < 1.0:
		along = Vector2(1.0, 0.0)
	var prod := Vector2(-along.normalized().y, along.normalized().x)
	_line(ci, stock_fore + prod * 7.0, stock_fore - prod * 7.0, trim, 2.4)
	if beat >= 3:
		var fly := stock_fore + Vector2(lerpf(6.0, 28.0, t), -1.0)
		_line(ci, stock_fore, fly, Color(1, 0.97, 0.88, 0.85), 1.8)
		_point(ci, fly, stock_fore, trim)
		return
	var bolt := Vector2(11.0, -1.0)
	if beat >= 1:
		bolt = stock_fore - rear
		if bolt.length() > 14.0:
			bolt = bolt.normalized() * 14.0
		if bolt.length() < 1.0:
			bolt = Vector2(11.0, 0.0)
	_line(ci, rear, rear + bolt, trim.lightened(0.25), 1.7)
	_point(ci, rear + bolt, rear, trim)


static func _buckler(ci: CanvasItem, hand: Vector2, trim: Color, cloth: Color) -> void:
	_box(ci, Rect2(hand.x - 1.0, hand.y - 14.0, 18.0, 28.0), trim)
	_box(ci, Rect2(hand.x + 3.0, hand.y - 8.0, 10.0, 16.0), cloth.lightened(0.08))
	_dot(ci, hand + Vector2(8.0, 0.0), 2.0, trim.lightened(0.35))


static func _shaft(ci: CanvasItem, rear: Vector2, tip: Vector2, trim: Color) -> void:
	var dir := tip - rear
	if dir.length() < 1.0:
		return
	var n := dir.normalized()
	_line(ci, rear - n * 12.0, tip, Color("c8b48a"), 2.8)
	_point(ci, tip, rear, trim)


static func _haft(ci: CanvasItem, rear: Vector2, tip: Vector2, color: Color, width: float) -> void:
	_line(ci, rear, tip, color, width)


static func _axe_head(ci: CanvasItem, rear: Vector2, tip: Vector2, trim: Color) -> void:
	var dir := tip - rear
	if dir.length() < 1.0:
		dir = Vector2(0.0, -1.0)
	dir = dir.normalized()
	var side := Vector2(-dir.y, dir.x)
	_poly(ci, PackedVector2Array([
		tip - dir * 3.0,
		tip + side * 12.0,
		tip + dir * 8.0 + side * 3.0,
		tip + dir * 2.0 - side * 2.0,
	]), trim)


static func _staff(ci: CanvasItem, beat: int, t: float, front: Vector2, tip: Vector2, ground: float, trim: Color) -> void:
	var foot := Vector2(front.x, ground)
	_line(ci, foot, tip, Color("c8b48a"), 2.8)
	_dot(ci, tip, 4.4, trim)
	if beat == 1:
		_arc(ci, tip, lerpf(2.5, 6.5, t), 0.0, TAU, 16, trim, 1.6)
	elif beat == 2:
		var fly := tip.lerp(tip + Vector2(34.0, 6.0), t)
		_arc(ci, fly, 6.5, 0.0, TAU, 18, trim, 2.1)
		_dot(ci, fly, 2.2, Color(1, 1, 1, 0.85))
	elif beat >= 3:
		_arc(ci, tip + Vector2(10.0, 2.0), 3.2, 0.0, TAU, 12, Color(trim.r, trim.g, trim.b, 0.45), 1.4)
	var spin := t * TAU + float(beat)
	_dot(ci, tip + Vector2(cos(spin) * 8.0, sin(spin) * 5.0), 1.6, trim.lightened(0.35))
	_dot(ci, tip + Vector2(cos(spin + 2.1) * 6.0, sin(spin + 2.1) * 4.0), 1.3, Color(1, 1, 1, 0.7))


static func _scroll(ci: CanvasItem, beat: int, rear: Vector2, front: Vector2, trim: Color, cloth: Color) -> void:
	var mid := (front + rear) * 0.5
	var span := front.distance_to(rear)
	if span < 11.0:
		_box(ci, Rect2(mid.x - 4.0, mid.y - 8.0, 8.0, 16.0), trim)
		return
	var left := minf(front.x, rear.x)
	_box(ci, Rect2(left, mid.y - 8.0, span, 16.0), trim.lightened(0.12))
	_line(ci, Vector2(left + 3.0, mid.y - 2.0), Vector2(left + span - 3.0, mid.y - 2.0), cloth.darkened(0.35), 1.2)
	if beat == 2:
		_dot(ci, mid + Vector2(0.0, -12.0), 2.6, Color("f2d38a"))
	if beat >= 1:
		_arc(ci, mid + Vector2(0.0, -10.0), 5.0 + float(beat), 0.4, 2.4, 8, Color(trim.r, trim.g, trim.b, 0.55), 1.4)
		_dot(ci, mid + Vector2(6.0, -14.0), 1.5, Color("fff6d0"))


static func _blade_to(ci: CanvasItem, hand: Vector2, tip: Vector2, color: Color, phase: String, beat: int, width: float) -> void:
	var dir := tip - hand
	if dir.length() < 1.0:
		return
	if phase == "act" and beat >= 2:
		var ghost := Color(color.r, color.g, color.b, 0.28)
		_line(ci, hand, hand + dir * 0.65 + Vector2(-6.0, -4.0), ghost, width * 0.7)
	var n := dir.normalized()
	var side := Vector2(-n.y, n.x) * width
	_poly(ci, PackedVector2Array([hand + side, hand - side, tip]), color)
	_line(ci, hand, tip, color.lightened(0.35), 1.1)


static func _guard(ci: CanvasItem, hand: Vector2, tip: Vector2, color: Color) -> void:
	var dir := tip - hand
	if dir.length() < 1.0:
		return
	var n := dir.normalized()
	var side := Vector2(-n.y, n.x) * 5.0
	var at := hand + n * 4.0
	_line(ci, at + side, at - side, color, 2.2)


static func _point(ci: CanvasItem, tip: Vector2, origin: Vector2, color: Color) -> void:
	var dir := tip - origin
	if dir.length() < 1.0:
		return
	dir = dir.normalized()
	var side := Vector2(-dir.y, dir.x) * 3.6
	var base := tip - dir * 8.0
	_poly(ci, PackedVector2Array([base + side, tip + dir * 2.0, base - side]), color)


static func _blade(ci: CanvasItem, hand: Vector2, tip: Vector2, color: Color, phase: String, beat: int, width: float) -> void:
	if phase == "act" and beat >= 2:
		var ghost := Color(color.r, color.g, color.b, 0.35)
		_line(ci, hand, hand + (tip - hand) * 0.7 + Vector2(-6.0, -4.0), ghost, width * 0.75)
	_line(ci, hand, tip, color, width)


static func draw_tip(ci: CanvasItem, at: Vector2, color: Color) -> void:
	_poly(ci, PackedVector2Array([
		at + Vector2(-2, 4),
		at + Vector2(10, -2),
		at + Vector2(-2, -6),
	]), color)


static func _horse(ci: CanvasItem, cloth: Color, trim: Color, step: float, drop: float) -> void:
	var body := Color("2a211c")
	var base := Vector2(0, drop)
	_ellipse(ci, base + Vector2(-4, 9), 19, 8.5, body.darkened(0.2))
	_ellipse(ci, base + Vector2(1, 7), 16, 7.2, body)
	_ellipse(ci, base + Vector2(15, 1), 7.4, 6.2, body.lightened(0.08))
	var hoofs: Array = [-13.0, -3.0, 8.0, 15.0]
	for i in hoofs.size():
		var hx := float(hoofs[i])
		var gait := step if i % 2 == 0 else -step
		_leg(ci, base + Vector2(hx, 12), Vector2(hx + gait * 7.0, 22), body.darkened(0.15), 2.6)
	_ellipse(ci, base + Vector2(2, 4), 6.5, 3.2, cloth)
	_line(ci, base + Vector2(18, -2), base + Vector2(28, -8), trim, 2.2)


static func _oval_leg(ci: CanvasItem, hip: Vector2, foot: Vector2, color: Color) -> void:
	var delta := foot - hip
	var length := maxf(delta.length(), 8.0)
	var angle := delta.angle()
	var mid := (hip + foot) * 0.5
	var pts := PackedVector2Array()
	var segs := 12
	for i in segs:
		var a := TAU * float(i) / float(segs)
		var local := Vector2(cos(a) * length * 0.5, sin(a) * 3.4).rotated(angle)
		pts.append(mid + local)
	_poly(ci, pts, color)
	_ellipse(ci, foot + Vector2(1.4, 0.4), 4.2, 1.8, Color(0.08, 0.06, 0.05))


static func _leg(ci: CanvasItem, hip: Vector2, foot: Vector2, color: Color, width: float) -> void:
	var knee := (hip + foot) * 0.5 + Vector2(-2.2, -1.2)
	var bend := clampf(hip.distance_to(foot), 8.0, 24.0)
	knee.y -= maxf(0.0, 16.0 - bend)
	_line(ci, hip, knee, color, width)
	_line(ci, knee, foot, color.darkened(0.14), width * 0.85)
	_ellipse(ci, foot + Vector2(2.0, 0.6), 5.0, 2.0, Color(0.08, 0.06, 0.05))


static func _arm(ci: CanvasItem, shoulder: Vector2, hand: Vector2, skin: Color, cloth: Color, width: float) -> void:
	var delta := hand - shoulder
	var mid := (shoulder + hand) * 0.5
	var elbow := mid + Vector2(-3.0, 4.0)
	if delta.length() > 3.0:
		var perp := Vector2(-delta.y, delta.x).normalized()
		if perp.y < 0.0:
			perp = -perp
		if perp.x > 0.15:
			perp = -perp
		elbow = mid + perp * clampf(delta.length() * 0.18, 3.0, 7.0)
	_line(ci, shoulder, elbow, cloth, width)
	_line(ci, elbow, hand, skin.darkened(0.06), width * 0.78)


static func _grip(chest: Vector2, arm: float) -> Vector2:
	var along := clampf((arm + 0.85) / 2.35, 0.0, 1.0)
	return chest + Vector2(lerpf(-16.0, 24.0, along), lerpf(7.0, -16.0, along))


static func _around(point: Vector2) -> Vector2:
	var pivot := Vector2(0.0, 21.0)
	return pivot + (point - pivot).rotated(_tilt)


static func _line(ci: CanvasItem, a: Vector2, b: Vector2, color: Color, width: float) -> void:
	ci.draw_line(_around(a), _around(b), color, width)


static func _dot(ci: CanvasItem, at: Vector2, radius: float, color: Color) -> void:
	ci.draw_circle(_around(at), radius, color)


static func _poly(ci: CanvasItem, pts: PackedVector2Array, color: Color) -> void:
	var turned := PackedVector2Array()
	for point in pts:
		turned.append(_around(point))
	if turned.size() >= 3:
		ci.draw_colored_polygon(turned, color)


static func _box(ci: CanvasItem, rect: Rect2, color: Color) -> void:
	_poly(ci, PackedVector2Array([
		rect.position,
		rect.position + Vector2(rect.size.x, 0.0),
		rect.position + rect.size,
		rect.position + Vector2(0.0, rect.size.y),
	]), color)


static func _arc(ci: CanvasItem, center: Vector2, radius: float, a0: float, a1: float, segs: int, color: Color, width: float) -> void:
	ci.draw_arc(_around(center), radius, a0 + _tilt, a1 + _tilt, segs, color, width)


static func _ellipse(ci: CanvasItem, center: Vector2, rx: float, ry: float, color: Color) -> void:
	var pts := PackedVector2Array()
	var segs := 14
	for i in segs:
		var angle := TAU * float(i) / float(segs)
		pts.append(_around(center + Vector2(cos(angle) * rx, sin(angle) * ry)))
	if pts.size() >= 3:
		ci.draw_colored_polygon(pts, color)


static func _is_beast(paint: String) -> bool:
	return paint == "howler" or paint == "viper" or paint == "storm" or paint == "herald" or paint == "shell" or paint == "moth" or paint == "elder" or paint == "glut" or paint == "brood" or paint == "ling" or paint == "walker" or paint == "runner" or paint == "oni"


static func paint_ailment(ci: CanvasItem, bone: float, still: float, clock: float) -> void:
	if still > 0.0:
		var ring := 0.28 + 0.22 * sin(clock * 6.0)
		_arc(ci, Vector2(0, -18), 24.0, 0.4, TAU - 0.2, 18, Color(0.62, 0.9, 0.7, ring), 2.2)
	if bone <= 0.0:
		return
	var blink := 0.2 + 0.8 * absf(sin(clock * 16.0))
	var chalk := Color(0.96, 0.94, 0.88, clampf(bone / 0.9, 0.0, 1.0) * blink)
	_line(ci, Vector2(-12, -36), Vector2(-3, -18), chalk, 2.4)
	_line(ci, Vector2(10, -38), Vector2(2, -16), chalk, 2.4)
	_line(ci, Vector2(-8, -6), Vector2(11, 0), chalk, 2.4)
	_dot(ci, Vector2(0, -46), 3.4, chalk)
	_line(ci, Vector2(-5, -48), Vector2(5, -43), chalk, 1.8)


static func _paint_beast(ci: CanvasItem, paint: String, phase: String, beat: int, t: float, clock: float, pose: Dictionary) -> void:
	var hang := float(pose.get("hang", 0.0))
	var calling := bool(pose.get("calling", false))
	var step := 0.0
	if phase == "march":
		step = sin(clock * 8.0)
	var chop := 0.0
	if phase == "act":
		if beat < 2:
			chop = -0.85
		elif beat == 2:
			chop = lerpf(-0.15, 1.0, t)
		else:
			chop = lerpf(1.0, 0.05, t)
	if phase == "poster":
		_poster_beast(ci, paint, str(pose.get("tale", "")))
		_tilt = 0.0
		return
	_tilt = 0.0
	match paint:
		"howler":
			_beast_howler(ci, phase, chop, step, hang)
		"viper":
			_beast_viper(ci, phase, chop, step, clock)
		"storm":
			_beast_storm(ci, phase, chop, clock)
		"herald":
			_beast_herald(ci, phase, chop, calling, clock)
		"shell":
			_beast_shell(ci, phase, chop, step)
		"moth":
			_beast_moth(ci, phase, chop, step)
		"elder":
			_beast_elder(ci, phase, chop, step)
		"glut":
			_beast_glut(ci, phase, chop, step, pose)
		"brood":
			_beast_brood(ci, phase, chop, step, false)
		"ling":
			_beast_brood(ci, phase, chop, step, true)
		"walker":
			_beast_walker(ci, phase, chop, step)
		"runner":
			_beast_runner(ci, phase, chop, step)
		"oni":
			_beast_oni(ci, phase, chop, step)
	if paint == "howler" or paint == "viper" or paint == "storm" or paint == "herald" or paint == "shell":
		_dire_stripe(ci)
	_tilt = 0.0


static func _beast_howler(ci: CanvasItem, phase: String, chop: float, step: float, hang: float) -> void:
	var fur := Color("4a3428")
	var belly := Color("6a5344")
	var face := Color("5c4a3c")
	_ellipse(ci, Vector2(2, 20), 18, 4.4, Color(0, 0, 0, 0.3))
	var hold := Vector2(-4, -22)
	var swing := Vector2(16, 4)
	if phase == "act":
		var along := clampf(chop * 0.5 + 0.5, 0.0, 1.0)
		swing = Vector2(lerpf(-6.0, 26.0, along), lerpf(-16.0, 10.0, along))
	elif hang > 0.4:
		swing = Vector2(10, 6)
	if hang > 0.25:
		_line(ci, Vector2(-26, -70), Vector2(18, -76), Color("2c261e"), 5.0)
		_line(ci, Vector2(-6, -72), hold, Color("4a3b30"), 2.4)
	var foot := 17.0 if hang < 0.45 else 10.0
	_line(ci, Vector2(-5, 8), Vector2(-8.0 - step * 5.0, foot), fur.darkened(0.25), 4.4)
	_line(ci, Vector2(4, 8), Vector2(8.0 + step * 5.0, foot), fur, 4.6)
	_ellipse(ci, Vector2(1, 3), 14, 12, fur)
	_ellipse(ci, Vector2(4, 5), 8, 7, belly)
	_line(ci, Vector2(-2, -4), hold, fur.darkened(0.1), 4.8)
	_dot(ci, hold, 3.4, face)
	_line(ci, Vector2(4, -2), swing, fur, 5.2)
	_dot(ci, swing, 3.6, face)
	if phase == "act" and chop > 0.35:
		_arc(ci, swing, 11.0, -1.1, 0.7, 10, Color(0.93, 0.78, 0.42, 0.75), 2.6)
	_ellipse(ci, Vector2(8, -12), 10, 9, fur)
	_ellipse(ci, Vector2(14, -11), 6.2, 4.6, face)
	_dot(ci, Vector2(16.5, -12), 1.4, Color("d6f5a8"))
	_poly(ci, PackedVector2Array([Vector2(2, -18), Vector2(-1, -28), Vector2(6, -16)]), fur)
	_poly(ci, PackedVector2Array([Vector2(10, -18), Vector2(14, -27), Vector2(16, -14)]), fur.darkened(0.12))
	_line(ci, Vector2(-10, 6), Vector2(-18, 12), fur.darkened(0.15), 3.4)


static func _beast_viper(ci: CanvasItem, phase: String, chop: float, step: float, clock: float) -> void:
	var scale_c := Color("2f6a45")
	var belly := Color("8a9a62")
	var lunge := 0.0
	if phase == "act":
		lunge = maxf(chop, 0.0) * 7.0
	_ellipse(ci, Vector2(2, 14), 24, 3.4, Color(0, 0, 0, 0.24))
	for coil in 5:
		var cx := -20.0 + float(coil) * 7.2
		var cy := 6.0 + sin(clock * 6.0 + float(coil) + step) * 2.2
		var rx := 5.2 + float(coil) * 0.35
		_ellipse(ci, Vector2(cx, cy), rx, 4.2, scale_c if coil % 2 == 0 else scale_c.darkened(0.15))
		_ellipse(ci, Vector2(cx + 0.6, cy + 1.0), rx * 0.45, 1.5, belly)
	var neck := Vector2(12.0, 4.0)
	var head := Vector2(18.0 + lunge, 1.0)
	_ellipse(ci, neck, 5.0, 3.6, scale_c)
	_poly(ci, PackedVector2Array([
		head + Vector2(-4, 0),
		head + Vector2(-1, -11),
		head + Vector2(5, -1),
	]), scale_c.darkened(0.2))
	_ellipse(ci, head, 6.4, 4.2, scale_c.lightened(0.05))
	_dot(ci, head + Vector2(2.4, -1.0), 1.45, Color("e24b3b"))
	_line(ci, head + Vector2(5.2, 0.6), head + Vector2(10.0, 3.2), Color("f4f4f0"), 1.5)
	_line(ci, head + Vector2(5.0, 2.2), head + Vector2(9.4, 5.4), Color("f4f4f0"), 1.5)
	if phase == "act" and chop > 0.25:
		_arc(ci, head + Vector2(6, 2), 7.0, -0.5, 0.85, 8, Color(0.72, 0.9, 0.45, 0.7), 2.0)


static func _beast_storm(ci: CanvasItem, phase: String, chop: float, clock: float) -> void:
	var robe := Color("1b2740")
	var cloud := Color("e8f2fb")
	var bolt := Color("d6f4ff")
	_ellipse(ci, Vector2(0, 20), 16, 4.0, Color(0, 0, 0, 0.28))
	_line(ci, Vector2(-5, 10), Vector2(-7, 18), robe.darkened(0.2), 3.6)
	_line(ci, Vector2(5, 10), Vector2(7, 18), robe, 3.6)
	_poly(ci, PackedVector2Array([
		Vector2(-7, -10),
		Vector2(7, -10),
		Vector2(13, 14),
		Vector2(-13, 14),
	]), robe)
	_line(ci, Vector2(-8, 6), Vector2(8, 8), Color("7ec8ff"), 2.0)
	_ellipse(ci, Vector2(0, -16), 6.5, 6.2, Color("d5e6f4"))
	_dot(ci, Vector2(-2.2, -16), 1.35, Color("e6c36a"))
	_dot(ci, Vector2(2.4, -16), 1.35, Color("e6c36a"))
	var puff := Vector2(sin(clock * 3.0) * 4.0, cos(clock * 2.4) * 2.0)
	_ellipse(ci, Vector2(-9, -12) + puff, 7, 4.2, cloud)
	_ellipse(ci, Vector2(8, -13) - puff * 0.6, 8, 4.6, cloud)
	var tip := Vector2(4, -32)
	if phase == "act":
		var lift := clampf(chop + 0.45, 0.0, 1.0)
		tip = Vector2(lerpf(2.0, 14.0, lift), lerpf(-20.0, -36.0, lift))
	_line(ci, Vector2(3, 0), tip, Color("8a7048"), 2.8)
	_dot(ci, tip, 2.6, bolt)
	var flick := sin(clock * 24.0) * 3.0
	_line(ci, tip, tip + Vector2(6.0 + flick, 7.0), bolt, 2.2)
	_line(ci, tip + Vector2(-2.0, 2.0), tip + Vector2(-8.0 + flick * 0.3, 9.0), Color(0.75, 0.9, 1.0, 0.85), 1.6)
	_line(ci, tip + Vector2(5.0, 5.0), tip + Vector2(12.0, 13.0), Color("fff6c8"), 1.7)
	_dot(ci, tip + Vector2(sin(clock * 8.0) * 7.0, 6.0), 1.5, Color(1, 1, 1, 0.75))
	if phase == "act" and chop > 0.3:
		_line(ci, tip + Vector2(8, 8), tip + Vector2(4, 16), bolt, 1.8)


static func _beast_herald(ci: CanvasItem, phase: String, chop: float, calling: bool, clock: float) -> void:
	var hide := Color("4a3050")
	var mouth := Color("1a1018")
	var gold := Color("e6c36a")
	var open := calling or (phase == "act" and beat_open(chop))
	_ellipse(ci, Vector2(0, 18), 13, 3.6, Color(0, 0, 0, 0.26))
	_line(ci, Vector2(-4, 8), Vector2(-6, 17), hide.darkened(0.25), 3.6)
	_line(ci, Vector2(3, 8), Vector2(6, 17), hide, 3.6)
	_poly(ci, PackedVector2Array([
		Vector2(-10, -2),
		Vector2(9, -4),
		Vector2(8, 12),
		Vector2(-8, 12),
	]), hide)
	_ellipse(ci, Vector2(3, -12), 7, 6.5, hide.lightened(0.06))
	_dot(ci, Vector2(1, -13), 1.15, gold)
	_dot(ci, Vector2(5, -13), 1.15, gold)
	var jaw := 3.6 if open else 1.8
	_ellipse(ci, Vector2(8, -9), 3.4, jaw, mouth)
	var horn := Vector2(12, -20)
	if open:
		horn = Vector2(14, -24)
	_line(ci, Vector2(4, -6), horn, Color("d7c49a"), 3.2)
	_poly(ci, PackedVector2Array([
		horn + Vector2(-3, 1),
		horn + Vector2(5, -2),
		horn + Vector2(1, 4),
	]), gold)
	if open:
		var mote := sin(clock * 7.0) * 2.5
		_dot(ci, horn + Vector2(8, 2 + mote), 2.3, gold)
		_dot(ci, horn + Vector2(13, 7 - mote), 1.7, Color("f3e6c8"))


static func _beast_shell(ci: CanvasItem, phase: String, chop: float, step: float) -> void:
	var plate := Color("6e7886")
	var rim := Color("e7eef6")
	var skin := Color("7f9474")
	var shove := 0.0
	if phase == "act":
		shove = maxf(chop, 0.0) * 5.0
	_ellipse(ci, Vector2(shove, 16), 22, 4.2, Color(0, 0, 0, 0.28))
	_line(ci, Vector2(-12, 8), Vector2(-14.0 - step * 2.0, 16), skin, 3.4)
	_line(ci, Vector2(-4, 10), Vector2(-3.0 + step * 2.0, 16), skin, 3.4)
	_line(ci, Vector2(5, 10), Vector2(6.0 - step, 16), skin, 3.4)
	_line(ci, Vector2(12, 8), Vector2(14.0 + step, 16), skin, 3.2)
	_ellipse(ci, Vector2(shove, 1), 20, 13, plate)
	_ellipse(ci, Vector2(shove - 3, -2), 13, 8, plate.lightened(0.1))
	_line(ci, Vector2(shove - 14, 2), Vector2(shove + 12, 4), plate.darkened(0.18), 1.6)
	_arc(ci, Vector2(shove, 1), 17.5, 3.4, 6.0, 14, rim, 2.6)
	_ellipse(ci, Vector2(16 + shove, 3), 5.2, 4.2, skin)
	_dot(ci, Vector2(18 + shove, 2.2), 1.15, Color("1a140c"))
	if phase == "act" and chop > 0.35:
		_arc(ci, Vector2(18 + shove, 5), 9.0, -0.7, 0.7, 8, Color(0.92, 0.94, 0.96, 0.75), 2.4)


static func beat_open(chop: float) -> bool:
	return chop > -0.2


static func _is_court(paint: String) -> bool:
	return paint == "bomber" or paint == "knives" or paint == "firebow" or paint == "fan" or paint == "ward" or paint == "javelin" or paint == "drum" or paint == "crow" or paint == "cow" or paint == "smog" or paint == "buck" or paint == "scope" or paint == "aria"


static func _paint_court(ci: CanvasItem, paint: String, phase: String, beat: int, t: float, clock: float, pose: Dictionary) -> void:
	var step := 0.0
	if phase == "march":
		step = sin(clock * 8.0)
	var chop := 0.0
	if phase == "act":
		if beat < 2:
			chop = -0.85
		elif beat == 2:
			chop = lerpf(-0.15, 1.0, t)
		else:
			chop = lerpf(1.0, 0.2, t)
	if phase == "poster":
		_poster_court(ci, paint, str(pose.get("tale", "")))
		_tilt = 0.0
		return
	var roost := float(pose.get("roost", 0.0))
	var spears := int(pose.get("spears", 0))
	_tilt = 0.0
	match paint:
		"bomber":
			_court_bomber(ci, step, chop, beat, t)
		"knives":
			_court_knives(ci, step, chop)
		"firebow":
			_court_firebow(ci, step, beat, chop)
		"fan":
			_court_fan(ci, step, chop, clock)
		"ward":
			_court_ward(ci, step, chop)
		"javelin":
			_court_javelin(ci, step, phase, spears, beat)
		"drum":
			_court_drum(ci, step, chop, phase, clock)
		"crow":
			_court_crow(ci, phase, chop, step, roost, clock)
		"cow":
			_court_cow(ci, phase, chop, step, roost, clock)
		"smog":
			_court_smog(ci, step, chop, phase, clock)
		"buck":
			_court_buck(ci, step, chop, phase, pose)
		"scope":
			_court_scope(ci, step, chop, phase, pose)
		"aria":
			_court_aria(ci, step, chop, phase, clock)
	_tilt = 0.0


static func _court_bomber(ci: CanvasItem, step: float, chop: float, beat: int, t: float) -> void:
	var chest := _court_person(ci, Color("241418"), Color("e24b3b"), step)
	var wind := clampf(chop, -0.2, 1.0)
	var hand := chest + Vector2(8.0 + wind * 6.0, -4.0 - wind * 8.0)
	_part_bomb(ci, hand, Color("e24b3b"), beat, t)


static func _court_person(ci: CanvasItem, cloth: Color, trim: Color, step: float) -> Vector2:
	var boot := Color("1c1e22")
	var hood := cloth.darkened(0.42)
	_ellipse(ci, Vector2(0, 18), 16, 4.2, Color(0, 0, 0, 0.28))
	_line(ci, Vector2(-5, 4), Vector2(-7 + step * 4.0, 16), boot, 4.2)
	_line(ci, Vector2(5, 4), Vector2(7 - step * 4.0, 16), boot, 4.2)
	_poly(ci, PackedVector2Array([
		Vector2(-6, 2),
		Vector2(-1, 2),
		Vector2(-2 + step * 3.0, 15),
		Vector2(-8 + step * 3.0, 15),
	]), Color("2c3440"))
	_poly(ci, PackedVector2Array([
		Vector2(1, 2),
		Vector2(6, 2),
		Vector2(8 - step * 3.0, 15),
		Vector2(2 - step * 3.0, 15),
	]), Color("2c3440"))
	_poly(ci, PackedVector2Array([
		Vector2(-12, -22),
		Vector2(12, -22),
		Vector2(13, 6),
		Vector2(-13, 6),
	]), cloth)
	_poly(ci, PackedVector2Array([
		Vector2(-9, -20),
		Vector2(9, -20),
		Vector2(8, 2),
		Vector2(-8, 2),
	]), cloth.darkened(0.18))
	_line(ci, Vector2(-8, -8), Vector2(8, 2), trim, 2.0)
	_box(ci, Rect2(-14, -6, 5, 8), Color("1a1e22"))
	_ellipse(ci, Vector2(-1.4, -33.0), 8.6, 8.8, hood)
	_ellipse(ci, Vector2(2.6, -31.4), 6.2, 6.8, Color("161214"))
	_line(ci, Vector2(-0.2, -32.6), Vector2(6.6, -31.4), Color("8e2430"), 2.2)
	_dot(ci, Vector2(5.2, -33.2), 1.15, Color("e23b3b"))
	_poly(ci, PackedVector2Array([
		Vector2(-5, -26),
		Vector2(2, -27),
		Vector2(0, -18),
		Vector2(-9, -16),
	]), trim.darkened(0.12))
	return Vector2(1, -14)


static func _court_blade(ci: CanvasItem, grip: Vector2, tip: Vector2) -> void:
	var steel := Color("d5dde6")
	var edge := Color("8d98a6")
	_line(ci, grip, tip, Color("6a5438"), 2.2)
	var dir := tip - grip
	if dir.length() < 1.0:
		dir = Vector2(1, 0)
	dir = dir.normalized()
	var side := Vector2(-dir.y, dir.x)
	var haft := grip + dir * 4.0
	_poly(ci, PackedVector2Array([
		haft + side * 2.2,
		haft - side * 2.2,
		tip,
	]), steel)
	_line(ci, haft, tip, edge, 1.1)


static func _court_knives(ci: CanvasItem, step: float, chop: float) -> void:
	var chest := _court_person(ci, Color("9a3030"), Color("e6c36a"), step)
	var thrust := clampf(chop, -0.3, 1.0)
	var high := chest + Vector2(-4, -2)
	var low := chest + Vector2(2, 8)
	var high_tip := high + Vector2(14.0 + thrust * 14.0, -16.0 + thrust * 8.0)
	var low_tip := low + Vector2(16.0 + thrust * 12.0, 8.0 + thrust * 2.0)
	if chop < 0.0:
		high_tip = high + Vector2(-8, -16)
		low_tip = low + Vector2(-6, -8)
	_court_blade(ci, high, high_tip)
	_court_blade(ci, low, low_tip)


static func _court_firebow(ci: CanvasItem, step: float, beat: int, chop: float) -> void:
	var chest := _court_person(ci, Color("2a2420"), Color("e24b3b"), step)
	var grip := chest + Vector2(4, 2)
	var pull := 0.0
	if beat == 2:
		pull = 0.35 + chop * 0.2
	elif beat >= 3:
		pull = 1.0
	var tube := grip + Vector2(6.0 + pull * 4.0, -2)
	_box(ci, Rect2(tube.x, tube.y - 4.0, 22.0, 8.0), Color("3a4048"))
	_box(ci, Rect2(tube.x + 18.0, tube.y - 5.5, 8.0, 11.0), Color("5a3030"))
	_line(ci, grip + Vector2(-2, 6), tube + Vector2(4, 2), Color("6a5438"), 2.2)
	var flame := Color("ff7a2a")
	var hot := Color("ffe08a")
	if pull > 0.2:
		_poly(ci, PackedVector2Array([
			tube + Vector2(26, 4),
			tube + Vector2(26, -4),
			tube + Vector2(34 + pull * 10.0, 0),
		]), flame)
		_dot(ci, tube + Vector2(28, 0), 2.4, hot)


static func _court_fan(ci: CanvasItem, step: float, chop: float, clock: float) -> void:
	var chest := _court_person(ci, Color("3a4650"), Color("5d8a48"), step)
	var hand := chest + Vector2(4, 6)
	var open := 0.35 + clampf(chop, 0.0, 1.0) * 0.85
	var pivot := hand + Vector2(8, -2)
	_box(ci, Rect2(hand.x - 6.0, hand.y - 6.0, 14.0, 12.0), Color("2c343c"))
	_box(ci, Rect2(pivot.x, pivot.y - 3.5, 16.0 + open * 8.0, 7.0), Color("5a646e"))
	_ellipse(ci, hand + Vector2(-8, 2), 5.0, 6.0, Color("3a4650"))
	if open > 0.7:
		var gust := 0.35 + 0.25 * sin(clock * 10.0)
		_arc(ci, pivot + Vector2(18, -6), 14.0, -0.8, 0.7, 8, Color(0.75, 0.9, 0.86, gust), 2.0)
		_arc(ci, pivot + Vector2(28, 2), 18.0, -0.6, 0.5, 8, Color(0.75, 0.9, 0.86, gust * 0.7), 1.6)


static func _court_ward(ci: CanvasItem, step: float, chop: float) -> void:
	var chest := _court_person(ci, Color("243044"), Color("d7b56a"), step)
	var shove := clampf(chop, 0.0, 1.0) * 8.0
	var shield := chest + Vector2(10.0 + shove, 2)
	_poly(ci, PackedVector2Array([
		shield + Vector2(-2, -16),
		shield + Vector2(16, -14),
		shield + Vector2(16, 16),
		shield + Vector2(-2, 18),
	]), Color("c4a574"))
	_poly(ci, PackedVector2Array([
		shield + Vector2(1, -12),
		shield + Vector2(13, -11),
		shield + Vector2(13, 12),
		shield + Vector2(1, 14),
	]), Color("e6d3a1"))
	_box(ci, Rect2(shield.x + 4.0, shield.y - 4.0, 6.0, 8.0), Color("2a3038"))
	_poly(ci, PackedVector2Array([
		Vector2(-8, -34),
		Vector2(9, -34),
		Vector2(8, -44),
		Vector2(-7, -46),
	]), Color("2a3038"))
	_dot(ci, Vector2(5.4, -33), 1.1, Color("d7e6f2"))


static func _court_javelin(ci: CanvasItem, step: float, phase: String, spears: int, beat: int) -> void:
	var chest := _court_person(ci, Color("243048"), Color("c4a574"), step)
	var shoulder := chest + Vector2(8, 4)
	if spears <= 0:
		_javelin_sword(ci, chest, shoulder, phase, beat)
		return
	var carried := mini(spears, 3)
	for lance_i in carried:
		var base := chest + Vector2(-14.0 - float(lance_i) * 3.0, 6.0)
		var top := base + Vector2(-4.0 + float(lance_i) * 3.0, -30.0)
		_lance(ci, base, top)
	var hand := chest + Vector2(10, -6)
	var tip := hand + Vector2(8, -22)
	if phase != "act":
		_arm(ci, shoulder, hand, Color("e7c2a4"), Color("243048"), 3.4)
		_lance(ci, hand, tip)
		return
	if beat <= 0:
		hand = chest + Vector2(-8, -16)
		tip = hand + Vector2(-12, -14)
	elif beat == 1:
		hand = chest + Vector2(2, -24)
		tip = hand + Vector2(4, -16)
	elif beat == 2:
		hand = chest + Vector2(16, -6)
		tip = hand + Vector2(24, 2)
	else:
		hand = chest + Vector2(18, 4)
		tip = hand
	_arm(ci, shoulder, hand, Color("e7c2a4"), Color("243048"), 3.4)
	if beat < 3:
		_lance(ci, hand, tip)


static func _lance(ci: CanvasItem, grip: Vector2, tip: Vector2) -> void:
	var dir := tip - grip
	if dir.length() < 1.0:
		return
	dir = dir.normalized()
	var side := Vector2(-dir.y, dir.x)
	var neck := tip - dir * 8.0
	_line(ci, grip, neck, Color("8a6844"), 2.8)
	_poly(ci, PackedVector2Array([
		neck + side * 3.2,
		neck - side * 3.2,
		tip,
	]), Color("e7eef6"))


static func _javelin_sword(ci: CanvasItem, chest: Vector2, shoulder: Vector2, phase: String, beat: int) -> void:
	var hand := chest + Vector2(6, 4)
	var tip := hand + Vector2(10, 8)
	if phase == "act":
		if beat <= 0:
			hand = chest + Vector2(-2, -2)
			tip = hand + Vector2(-10, -18)
		elif beat == 1:
			hand = chest + Vector2(4, -8)
			tip = hand + Vector2(2, -20)
		elif beat == 2:
			hand = chest + Vector2(12, 0)
			tip = hand + Vector2(20, 6)
		else:
			hand = chest + Vector2(8, 6)
			tip = hand + Vector2(8, 12)
	_arm(ci, shoulder, hand, Color("e7c2a4"), Color("243048"), 3.4)
	_court_blade(ci, hand, tip)


static func _court_drum(ci: CanvasItem, step: float, chop: float, phase: String, clock: float) -> void:
	var chest := _court_person(ci, Color("6a3a55"), Color("e6c36a"), step)
	var drum := chest + Vector2(-2, 10)
	_ellipse(ci, drum, 11, 7.5, Color("8e2f2a"))
	_ellipse(ci, drum + Vector2(0, -3), 9, 3.2, Color("e6c36a"))
	_line(ci, drum + Vector2(-9, -1), drum + Vector2(9, -1), Color("5a241c"), 1.4)
	var stick_hand := chest + Vector2(6, 2)
	var hit := drum + Vector2(4, -6)
	if phase != "act":
		hit = chest + Vector2(10, -8)
	elif chop < 0.2:
		hit = chest + Vector2(12, -14)
	_line(ci, stick_hand, hit, Color("6a5438"), 2.0)
	_dot(ci, hit, 2.0, Color("d7c4a2"))
	var mic_hand := chest + Vector2(-6, -2)
	var mic := chest + Vector2(4, -18)
	_line(ci, mic_hand, mic, Color("8d98a6"), 1.8)
	_ellipse(ci, mic + Vector2(3, -2), 4.2, 5.0, Color("c5ccd6"))
	_dot(ci, mic + Vector2(3, -2), 1.5, Color("4a5560"))
	if phase == "act":
		var bob := sin(clock * 8.0) * 2.0
		_court_note(ci, chest + Vector2(16, -28 + bob))
		_court_note(ci, chest + Vector2(26, -18 - bob))


static func _court_note(ci: CanvasItem, at: Vector2) -> void:
	var ink := Color("f4efe4")
	_ellipse(ci, at, 3.2, 2.4, ink)
	_line(ci, at + Vector2(3, 0), at + Vector2(3, -12), ink, 1.3)


static func _court_crow(ci: CanvasItem, phase: String, chop: float, step: float, roost: float, clock: float) -> void:
	var ink := Color("1c2228")
	var arm := Color("8d97a3")
	_ellipse(ci, Vector2(0, 16), 14, 3.2, Color(0, 0, 0, 0.28))
	var body := Vector2(0, -6)
	if phase == "march":
		body.y += step * 2.0
	if phase == "act":
		body.x += clampf(chop, 0.0, 1.0) * 8.0
		body.y += 4.0
	if roost > 0.0:
		body.y = 2.0
	_box(ci, Rect2(body.x - 10.0, body.y - 6.0, 20.0, 12.0), ink)
	_ellipse(ci, body + Vector2(8, 0), 3.2, 3.2, Color("7ec8ff"))
	var spin := clock * (4.0 if roost <= 0.0 else 0.6)
	var hubs: Array = [Vector2(-16, -10), Vector2(16, -10), Vector2(-16, 8), Vector2(16, 8)]
	for hub_i in hubs.size():
		var hub: Vector2 = body + (hubs[hub_i] as Vector2)
		_line(ci, body, hub, arm, 1.6)
		var blade := Vector2(cos(spin + float(hub_i)), sin(spin + float(hub_i))) * 7.0
		_line(ci, hub - blade, hub + blade, Color("d7dde6"), 1.8)
		_dot(ci, hub, 1.6, Color("e6c36a"))
	if phase == "act" and chop > 0.4:
		_line(ci, body + Vector2(10, 0), body + Vector2(24, 2), Color("ff7a2a"), 2.2)


static func _court_cow(ci: CanvasItem, phase: String, chop: float, step: float, roost: float, clock: float) -> void:
	var hide := Color("8a5a32")
	var belly := Color("f0e2c8")
	var hoof := Color("2a2420")
	var lunge := 0.0
	if phase == "act":
		lunge = clampf(chop, 0.0, 1.0) * 14.0
	var bob := 0.0
	if phase == "march":
		bob = step * 2.2
	var dip := 6.0 if roost > 0.0 else 0.0
	var lift := 0.0
	if phase == "march":
		lift = step * 5.0
	elif roost > 0.0:
		lift = maxf(0.0, sin(clock * 7.0)) * 5.0
	_ellipse(ci, Vector2(4, 18), 18, 3.4, Color(0, 0, 0, 0.28))
	var body := Vector2(lunge * 0.3, -2.0 + bob)
	_line(ci, body + Vector2(-12, 6), body + Vector2(-14, 16 - lift), hoof, 3.0)
	_line(ci, body + Vector2(-6, 6), body + Vector2(-5, 16 + lift), hoof, 3.0)
	_line(ci, body + Vector2(8, 6), body + Vector2(10, 16 - lift), hoof, 3.0)
	_line(ci, body + Vector2(14, 6), body + Vector2(16, 16 + lift), hoof, 3.0)
	_ellipse(ci, body + Vector2(2, 1), 18, 9.0, hide)
	_ellipse(ci, body + Vector2(3, 5.6), 8.5, 3.2, belly)
	var flick := sin(clock * 5.0) * 2.2
	_line(ci, body + Vector2(-15, -2), body + Vector2(-22, 4 + flick), hide, 1.8)
	_ellipse(ci, body + Vector2(-22, 6 + flick), 2.4, 2.8, hoof)
	var head := body + Vector2(17 + lunge * 0.45, -6 + dip)
	if phase == "act" and chop > 0.28:
		head.y += 5.0
	_ellipse(ci, head, 6.6, 5.4, hide)
	_ellipse(ci, head + Vector2(5.2, 1.2), 3.6, 2.5, Color("c47a6a"))
	_dot(ci, head + Vector2(2.2, -1.1), 0.95, Color("1c140e"))
	_ellipse(ci, head + Vector2(-1.6, -4.2), 2.4, 1.5, hide)
	_line(ci, head + Vector2(-1, -4), head + Vector2(-5, -13), Color("f4efe4"), 1.9)
	_line(ci, head + Vector2(2.2, -4.2), head + Vector2(7, -12), Color("f4efe4"), 1.9)
	if phase == "act" and chop > 0.45:
		_line(ci, head + Vector2(7, 1), head + Vector2(16, 3), Color("ffd9a0"), 1.6)


static func _dire_stripe(ci: CanvasItem) -> void:
	_line(ci, Vector2(-8, -18), Vector2(10, -8), Color("c44536"), 2.2)
	_poly(ci, PackedVector2Array([
		Vector2(8, -28),
		Vector2(14, -24),
		Vector2(6, -20),
	]), Color("2a3038"))


static func _court_smog(ci: CanvasItem, step: float, chop: float, phase: String, clock: float) -> void:
	var chest := _court_person(ci, Color("c9a227"), Color("f4efe4"), step)
	_box(ci, Rect2(chest.x - 16.0, chest.y - 4.0, 8.0, 14.0), Color("b23a2f"))
	_ellipse(ci, chest + Vector2(-12, -8), 4.0, 3.0, Color("d7dde6"))
	var hose := chest + Vector2(-8, 2)
	var nozzle := chest + Vector2(16.0 + clampf(chop, 0.0, 1.0) * 6.0, -4.0)
	_line(ci, hose, nozzle, Color("2a3038"), 3.2)
	_box(ci, Rect2(nozzle.x, nozzle.y - 3.0, 8.0, 6.0), Color("d7dde6"))
	if phase == "march" or phase == "act":
		var puff := 0.45 + 0.25 * sin(clock * 9.0)
		_ellipse(ci, nozzle + Vector2(14, -6), 7.0, 5.0, Color(0.9, 0.91, 0.9, puff))
		_ellipse(ci, nozzle + Vector2(22, -14), 5.0, 4.0, Color(0.82, 0.84, 0.84, puff * 0.8))


static func _court_buck(ci: CanvasItem, step: float, chop: float, phase: String, pose: Dictionary) -> void:
	var chest := _court_person(ci, Color("3a4654"), Color("d7b56a"), step)
	var pump := 0.0
	if phase == "act":
		pump = clampf(chop, 0.0, 1.0) * 6.0
	if float(pose.get("loading", 0.0)) > 0.05:
		pump = 8.0
	var stock := chest + Vector2(-8, 6)
	var muzzle := chest + Vector2(18, -4)
	_line(ci, stock + Vector2(0, 4), stock, Color("4a4034"), 4.0)
	_line(ci, stock, muzzle, Color("2a3038"), 5.0)
	_line(ci, stock + Vector2(6, 1), stock + Vector2(6 + pump, 7), Color("6a5438"), 3.2)
	_box(ci, Rect2(muzzle.x - 1.0, muzzle.y - 4.0, 14.0, 8.0), Color("1c1e22"))
	if phase == "act" and chop > 0.55:
		_poly(ci, PackedVector2Array([
			muzzle + Vector2(10, 2),
			muzzle + Vector2(10, -2),
			muzzle + Vector2(20, 0),
		]), Color("ffe08a"))


static func _court_scope(ci: CanvasItem, step: float, chop: float, phase: String, pose: Dictionary) -> void:
	var chest := _court_person(ci, Color("3d4a38"), Color("8d97a3"), step)
	var stock := chest + Vector2(-12, 4)
	var muzzle := chest + Vector2(26, -8)
	if float(pose.get("loading", 0.0)) > 0.05 or (phase != "act" and float(pose.get("bolt", 0.0)) > 0.4):
		muzzle.y += 3.0
	_line(ci, stock + Vector2(-2, 6), stock, Color("3a4034"), 3.4)
	_line(ci, stock, muzzle, Color("1c1e22"), 3.6)
	_box(ci, Rect2(chest.x + 2.0, chest.y - 14.0, 16.0, 4.0), Color("2a3038"))
	_line(ci, chest + Vector2(8, -10), chest + Vector2(8, -16), Color("8d97a3"), 1.8)
	_box(ci, Rect2(muzzle.x, muzzle.y - 2.5, 12.0, 5.0), Color("3a4048"))
	if phase == "act" and chop > 0.45:
		_line(ci, muzzle, muzzle + Vector2(16, -1), Color("ffe08a"), 2.0)
		_dot(ci, muzzle + Vector2(6, 0), 2.2, Color("ff7a2a"))


static func _court_aria(ci: CanvasItem, step: float, chop: float, phase: String, clock: float) -> void:
	var chest := _court_person(ci, Color("6a3a55"), Color("f4efe4"), step)
	_ellipse(ci, Vector2(1, -30), 8.0, 6.0, Color("3a2418"))
	_line(ci, Vector2(-6, -36), Vector2(-10, -28), Color("3a2418"), 2.4)
	var hand := chest + Vector2(4, 2)
	var mic := hand + Vector2(6.0, -16.0 - clampf(chop, 0.0, 1.0) * 4.0)
	_line(ci, hand, mic, Color("8d98a6"), 2.0)
	_ellipse(ci, mic, 3.4, 5.2, Color("d7dde6"))
	_dot(ci, mic + Vector2(0, -1), 1.3, Color("2a3038"))
	if phase == "act" or phase == "march":
		var bob := sin(clock * 7.0) * 3.0
		_court_note(ci, chest + Vector2(16, -24 + bob))
		_court_note(ci, chest + Vector2(24, -12 - bob))


static func _beast_walker(ci: CanvasItem, phase: String, chop: float, step: float) -> void:
	var hide := Color("4e5a3a")
	var plate := Color("2a3038")
	_ellipse(ci, Vector2(0, 18), 16, 4.0, Color(0, 0, 0, 0.3))
	_line(ci, Vector2(-4, 0), Vector2(-8 + step * 6.0, 16), plate, 4.0)
	_line(ci, Vector2(4, 0), Vector2(8 - step * 6.0, 16), plate, 4.0)
	_ellipse(ci, Vector2(0, -8), 9, 12, hide)
	_line(ci, Vector2(-8, -10), Vector2(-14, 2), hide, 3.4)
	_ellipse(ci, Vector2(0.6, -23.2), 7.2, 7.0, Color("1a1614"))
	_ellipse(ci, Vector2(2.4, -21.6), 5.2, 5.4, Color("121614"))
	_line(ci, Vector2(0.4, -22.4), Vector2(5.6, -21.4), Color("3d5a32"), 1.8)
	_dot(ci, Vector2(4.6, -22.8), 1.1, Color("d6f5a8"))
	var hand := Vector2(8, -6)
	var tip := hand + Vector2(8, 8)
	if phase == "act":
		tip = hand + Vector2(12.0 + clampf(chop, 0.0, 1.0) * 10.0, -8.0 + clampf(chop, 0.0, 1.0) * 14.0)
	_line(ci, Vector2(6, -12), hand, hide, 3.2)
	_court_blade(ci, hand, tip)


static func _beast_runner(ci: CanvasItem, phase: String, chop: float, step: float) -> void:
	var hide := Color("5c6844")
	var lean := 8.0 if phase == "march" else 2.0
	_ellipse(ci, Vector2(4, 18), 18, 3.6, Color(0, 0, 0, 0.28))
	_line(ci, Vector2(-2, 0), Vector2(-10 + step * 6.0, 16), Color("1c1e22"), 3.2)
	_line(ci, Vector2(6, -2), Vector2(14 - step * 4.0, 14), Color("1c1e22"), 3.2)
	_ellipse(ci, Vector2(lean, -8), 12, 7, hide)
	_ellipse(ci, Vector2(lean + 8.2, -17.2), 6.4, 6.0, Color("1a1614"))
	_ellipse(ci, Vector2(lean + 10.4, -15.6), 4.6, 4.4, Color("121614"))
	_line(ci, Vector2(lean + 8.4, -16.2), Vector2(lean + 13.2, -15.2), Color("3d5a32"), 1.6)
	_dot(ci, Vector2(lean + 12.4, -16.6), 1.0, Color("d6f5a8"))
	var tip := Vector2(lean + 18.0 + clampf(chop, 0.0, 1.0) * 8.0, -4)
	_court_blade(ci, Vector2(lean + 8, -6), tip)


static func _beast_oni(ci: CanvasItem, phase: String, chop: float, step: float) -> void:
	var hide := Color("6a3030")
	var iron := Color("3a4048")
	_ellipse(ci, Vector2(0, 20), 22, 5, Color(0, 0, 0, 0.32))
	_line(ci, Vector2(-8, 4), Vector2(-10 + step * 3.0, 18), iron, 5.0)
	_line(ci, Vector2(8, 4), Vector2(10 - step * 3.0, 18), iron, 5.0)
	_ellipse(ci, Vector2(0, -6), 18, 16, hide)
	_poly(ci, PackedVector2Array([
		Vector2(-16, -8),
		Vector2(-22, -20),
		Vector2(-8, -14),
	]), iron)
	_poly(ci, PackedVector2Array([
		Vector2(16, -8),
		Vector2(24, -22),
		Vector2(8, -14),
	]), iron)
	_ellipse(ci, Vector2(0.4, -25.2), 9.2, 8.8, Color("1a1214"))
	_ellipse(ci, Vector2(2.6, -23.4), 6.4, 6.2, Color("2a1418"))
	_line(ci, Vector2(0.2, -24.2), Vector2(6.4, -23.0), Color("8e2430"), 2.0)
	_dot(ci, Vector2(5.2, -24.6), 1.25, Color("e23b3b"))
	_poly(ci, PackedVector2Array([
		Vector2(-4, -30),
		Vector2(-12, -42),
		Vector2(0, -32),
	]), Color("e6c36a"))
	_poly(ci, PackedVector2Array([
		Vector2(6, -30),
		Vector2(14, -42),
		Vector2(2, -32),
	]), Color("e6c36a"))
	var grip := Vector2(10, -4)
	var tip := grip + Vector2(8.0, -22.0 + clampf(chop, 0.0, 1.0) * 28.0)
	if phase != "act":
		tip = grip + Vector2(6, -18)
	_line(ci, grip, tip, Color("6a5438"), 3.4)
	_poly(ci, PackedVector2Array([
		tip + Vector2(-5, 2),
		tip + Vector2(5, 2),
		tip + Vector2(0, -10),
	]), Color("d7dde6"))


static func _beast_moth(ci: CanvasItem, phase: String, chop: float, step: float) -> void:
	var wing := Color("c4a574")
	var membrane := Color("e6d3a1")
	var body := Color("5c4030")
	var flap := step * 8.0
	if phase == "act":
		flap = 2.0 + clampf(chop, 0.0, 1.0) * 14.0
	_ellipse(ci, Vector2(4, 14), 8, 2.2, Color(0, 0, 0, 0.18))
	_ellipse(ci, Vector2(-6, -16 - flap * 0.3), 10, 6, wing)
	_ellipse(ci, Vector2(-14, -6 + flap * 0.2), 8, 4.5, membrane)
	_ellipse(ci, Vector2(16, -14 - flap * 0.3), 10, 6, wing)
	_ellipse(ci, Vector2(22, -4 + flap * 0.2), 7, 4, membrane)
	_ellipse(ci, Vector2(2, -2), 5.5, 11, body)
	_ellipse(ci, Vector2(6.6, -13.0), 5.0, 4.6, Color("2a221c"))
	_ellipse(ci, Vector2(8.2, -11.6), 3.4, 3.2, Color("1a1614"))
	_dot(ci, Vector2(9.4, -12.2), 1.0, Color("d6f5a8"))
	_line(ci, Vector2(6, -14), Vector2(12, -18), Color("2a2420"), 1.3)
	_line(ci, Vector2(7, -13), Vector2(13, -15), Color("2a2420"), 1.3)
	var sting := Vector2(2, 12)
	if phase == "act":
		sting = Vector2(14.0 + clampf(chop, 0.0, 1.0) * 10.0, 4.0)
	_line(ci, Vector2(2, 8), sting, Color("2a2420"), 2.2)
	_dot(ci, sting, 1.8, Color("c44536"))


static func _beast_elder(ci: CanvasItem, phase: String, chop: float, step: float) -> void:
	var coat := Color("4a4038")
	var hair := Color("f4efe4")
	_ellipse(ci, Vector2(0, 18), 14, 3.6, Color(0, 0, 0, 0.28))
	var limp := step * 3.0
	_line(ci, Vector2(-4, 2), Vector2(-8 + limp, 16), Color("1c1e22"), 3.0)
	_line(ci, Vector2(3, 4), Vector2(2, 16), Color("1c1e22"), 3.0)
	_poly(ci, PackedVector2Array([
		Vector2(-8, -8),
		Vector2(6, -18),
		Vector2(8, 6),
		Vector2(-10, 8),
	]), coat)
	_ellipse(ci, Vector2(2.4, -25.2), 7.4, 6.8, Color("1a1614"))
	_ellipse(ci, Vector2(4.2, -23.6), 5.0, 4.6, Color("3a342e"))
	_line(ci, Vector2(2.2, -24.2), Vector2(7.0, -23.4), Color("9a8c80"), 1.6)
	_dot(ci, Vector2(6.2, -24.6), 1.1, Color("f4efe4"))
	_ellipse(ci, Vector2(4, -30), 7.0, 3.4, hair)
	var grip := Vector2(-6, 0)
	var tip := grip + Vector2(-4, 14)
	if phase == "act":
		tip = grip + Vector2(16.0 * clampf(chop, 0.0, 1.0), -8.0 + clampf(chop, 0.0, 1.0) * 16.0)
	_line(ci, grip, tip, Color("6a5438"), 3.0)
	_ellipse(ci, tip, 4.2, 3.4, Color("8a9098"))


static func _beast_glut(ci: CanvasItem, phase: String, chop: float, step: float, pose: Dictionary) -> void:
	var hide := Color("6a4030")
	var belly := Color("8a705c")
	var sit := float(pose.get("sit", 0.0))
	var drop := 10.0 if sit > 0.05 else 0.0
	_ellipse(ci, Vector2(2, 20), 24, 5, Color(0, 0, 0, 0.32))
	if sit <= 0.05:
		_line(ci, Vector2(-10, 6), Vector2(-16 + step * 3.0, 18), hide, 6.0)
		_line(ci, Vector2(8, 8), Vector2(16 - step * 3.0, 18), hide, 6.0)
	else:
		_ellipse(ci, Vector2(-12, 14), 8, 4, hide)
		_ellipse(ci, Vector2(14, 14), 8, 4, hide)
	_ellipse(ci, Vector2(0, 2 + drop), 20, 13, hide)
	_ellipse(ci, Vector2(2, 4 + drop), 14, 10, belly)
	_line(ci, Vector2(-16, -2 + drop), Vector2(-24, 6 + drop), hide, 4.0)
	_ellipse(ci, Vector2(4.4, -15.2 + drop), 10.0, 8.6, Color("1a1614"))
	_ellipse(ci, Vector2(6.6, -13.6 + drop), 6.8, 6.0, Color("2a221c"))
	_dot(ci, Vector2(9.2, -14.6 + drop), 1.15, Color("d6f5a8"))
	var open := sit > 0.05 or (phase == "act" and chop > 0.15)
	if open:
		_ellipse(ci, Vector2(16, -8 + drop), 8, 7, Color("6a2030"))
		_poly(ci, PackedVector2Array([
			Vector2(10, -14 + drop),
			Vector2(18, -15 + drop),
			Vector2(14, -8 + drop),
		]), Color("f4efe4"))
		_poly(ci, PackedVector2Array([
			Vector2(12, -2 + drop),
			Vector2(20, -3 + drop),
			Vector2(16, -9 + drop),
		]), Color("f4efe4"))
	else:
		_line(ci, Vector2(12, -10 + drop), Vector2(18, -8 + drop), Color("6a2030"), 2.0)


static func _beast_brood(ci: CanvasItem, phase: String, chop: float, step: float, small: bool) -> void:
	var scale := 0.62 if small else 1.0
	var ink := Color("2a2428")
	var leg := Color("4a3840")
	_ellipse(ci, Vector2(0, 16 * scale), 12 * scale, 3 * scale, Color(0, 0, 0, 0.28))
	var body := Vector2(0, -2 * scale)
	_ellipse(ci, body + Vector2(-6 * scale, 4 * scale), 9 * scale, 7 * scale, ink)
	_ellipse(ci, body + Vector2(7 * scale, -2 * scale), 7 * scale, 6 * scale, ink.lightened(0.08))
	for leg_i in 8:
		var side := -1.0 if leg_i < 4 else 1.0
		var slot := float(leg_i % 4)
		var sway := step * 5.0 * side * (1.0 if int(slot) % 2 == 0 else -1.0)
		if phase == "act":
			sway = clampf(chop, 0.0, 1.0) * 7.0 * side
		var hip := body + Vector2(side * 4.0 * scale, (-8.0 + slot * 5.0) * scale)
		var knee := hip + Vector2(side * 8.0 * scale, -4.0 * scale)
		var foot := hip + Vector2(side * (14.0 * scale + sway), 10.0 * scale)
		_line(ci, hip, knee, leg, 1.8 if small else 2.4)
		_line(ci, knee, foot, leg, 1.8 if small else 2.4)
	var bite := body + Vector2(12 * scale, 0)
	if phase == "act":
		bite.x += clampf(chop, 0.0, 1.0) * 6.0 * scale
	_line(ci, body + Vector2(4 * scale, -2 * scale), bite + Vector2(0, -3 * scale), Color("e7d2b0"), 1.6)
	_line(ci, body + Vector2(4 * scale, 2 * scale), bite + Vector2(0, 3 * scale), Color("e7d2b0"), 1.6)
	_dot(ci, body + Vector2(6 * scale, -3 * scale), 1.1, Color("c44536"))


# Poses used only by the opening poster. The fight never asks for phase "poster".
static func _poster_pose(name: String) -> Dictionary:
	var row := _poster_row(name)
	return {
		"lean": float(row[0]),
		"squat": float(row[1]),
		"step": float(row[2]),
		"breath": 0.0,
		"rise": float(row[4]),
		"tilt": float(row[5]),
		"rear": Vector2(float(row[6]), float(row[7])),
		"front": Vector2(float(row[8]), float(row[9])),
		"tip": Vector2(float(row[10]), float(row[11])),
	}


static func _poster_row(name: String) -> Array:
	match name:
		"highguard":
			return _tk(-5, 2, -0.45, 0, 0, -0.5, -12, -2, 2, -20, -6, -42)
		"kneel":
			return _tk(2, 12, 0.9, 0, 0, 0.08, -6, 8, 0, -30, 0, -30)
		"leap":
			return _tk(7, -2, 0.15, 0, -18, -0.35, -18, 8, 8, -10, -6, -30)
		"shoulder":
			return _tk(1, 1, 0.25, 0, 0, 0.28, 6, -6, 10, -16, -8, -34)
		"plant":
			return _tk(6, 4, 0.8, 0, 0, 0.1, 2, 24, 5, 2, -2, -38)
		"drawup":
			return _tk(-3, 1, -0.2, 0, 0, -0.55, -1, -14, 16, -12, 16, -12)
		"overhead":
			return _tk(-3, 5, -0.55, 0, 0, -0.62, -14, -2, -2, -20, -18, -36)
		"offer":
			return _tk(1, 3, 0.15, 0, 0, 0.32, -8, 1, 12, 5, 12, 5)
		"lantern":
			return _tk(-2, 1, 0.1, 0, -4, -0.2, -14, 8, 4, -18, 6, -32)
		"crouch":
			return _tk(9, 15, 1.15, 0, 0, 0.48, 2, 8, 16, 10, 26, 16)
		"staffplant":
			return _tk(2, 2, 0.35, 0, 0, 0.12, -16, -12, 5, 2, 3, -30)
		"wide":
			return _tk(0, 9, 1.45, 0, 0, 0.0, 1, 2, 5, -8, 2, -42)
		_:
			return _tk(0, 1, 0.2, 0, 0, 0, -4, 6, 8, 2, 14, -10)


static func _poster_court(ci: CanvasItem, paint: String, name: String) -> void:
	match paint:
		"ward":
			_poster_ward(ci)
		"knives":
			_poster_knives(ci)
		"javelin":
			_poster_javelin(ci)
		"firebow":
			_poster_firebow(ci)
		"fan":
			_poster_fan(ci)
		"drum":
			_poster_drum(ci)
		"crow":
			_poster_crow(ci)
		"bomber":
			_poster_bomber(ci)
		"cow":
			_poster_cow(ci)
		"smog":
			_poster_smog(ci)
		"buck":
			_poster_buck(ci)
		"scope":
			_poster_scope(ci)
		"aria":
			_poster_aria(ci)
		_:
			_poster_hooded(ci, Color("243044"), Color("d7b56a"), 0.4, 0.0, name)


static func _poster_hooded(ci: CanvasItem, cloth: Color, trim: Color, step: float, squat: float, _name: String) -> Vector2:
	var boot := Color("1c1e22")
	var hip := 6.0 + squat
	_ellipse(ci, Vector2(0, 18), 16, 4.0, Color(0, 0, 0, 0.28))
	_line(ci, Vector2(-5, hip), Vector2(-9.0 - step * 10.0, 17), boot, 4.2)
	_line(ci, Vector2(5, hip), Vector2(8.0 + step * 8.0, 17), boot, 4.2)
	var top := -22.0 + squat
	_poly(ci, PackedVector2Array([
		Vector2(-12, top),
		Vector2(12, top),
		Vector2(13, hip + 2.0),
		Vector2(-13, hip + 2.0),
	]), cloth)
	_poly(ci, PackedVector2Array([
		Vector2(-8, top + 2.0),
		Vector2(8, top + 2.0),
		Vector2(7, hip - 2.0),
		Vector2(-7, hip - 2.0),
	]), cloth.darkened(0.18))
	_line(ci, Vector2(-7, top + 12.0), Vector2(8, hip), trim, 2.0)
	var head := Vector2(-1.0, top - 10.0)
	_ellipse(ci, head, 8.4, 8.6, cloth.darkened(0.42))
	_ellipse(ci, head + Vector2(3.4, 1.4), 6.0, 6.4, Color("161214"))
	_line(ci, head + Vector2(1.2, 0.4), head + Vector2(7.2, 1.4), Color("8e2430"), 2.0)
	_dot(ci, head + Vector2(6.0, -0.2), 1.15, Color("e23b3b"))
	return Vector2(1, top + 8.0)


static func _poster_ward(ci: CanvasItem) -> void:
	_tilt = 0.15
	var chest := _poster_hooded(ci, Color("243044"), Color("d7b56a"), 0.2, 10.0, "")
	_line(ci, Vector2(-6, 12), Vector2(-4, 16), Color("1c1e22"), 4.0)
	var shield := chest + Vector2(4, -18)
	_poly(ci, PackedVector2Array([
		shield + Vector2(-14, -6),
		shield + Vector2(14, -10),
		shield + Vector2(12, 16),
		shield + Vector2(-16, 14),
	]), Color("c4a574"))
	_poly(ci, PackedVector2Array([
		shield + Vector2(-8, -2),
		shield + Vector2(8, -4),
		shield + Vector2(7, 10),
		shield + Vector2(-9, 9),
	]), Color("e6d3a1"))
	_tilt = 0.0


static func _poster_knives(ci: CanvasItem) -> void:
	_tilt = -0.08
	var chest := _poster_hooded(ci, Color("9a3030"), Color("e6c36a"), 0.85, 4.0, "")
	_court_blade(ci, chest + Vector2(-2, -4), chest + Vector2(-18, -28))
	_court_blade(ci, chest + Vector2(2, -2), chest + Vector2(20, -26))
	_tilt = 0.0


static func _poster_javelin(ci: CanvasItem) -> void:
	_tilt = -0.35
	var chest := _poster_hooded(ci, Color("243048"), Color("c4a574"), -0.3, 1.0, "")
	var hand := chest + Vector2(-6, -6)
	var tip := hand + Vector2(-22, -8)
	_court_blade(ci, hand, tip)
	_line(ci, chest + Vector2(6, 2), chest + Vector2(18, -2), Color("d7c4a2"), 2.4)
	_tilt = 0.0


static func _poster_firebow(ci: CanvasItem) -> void:
	_tilt = -0.7
	var chest := _poster_hooded(ci, Color("2a2420"), Color("e24b3b"), 0.15, 2.0, "")
	var grip := chest + Vector2(2, -2)
	var tube := grip + Vector2(8, -16)
	_box(ci, Rect2(tube.x - 3.0, tube.y, 8.0, 22.0), Color("3a4048"))
	_box(ci, Rect2(tube.x - 4.0, tube.y - 6.0, 10.0, 8.0), Color("5a3030"))
	_poly(ci, PackedVector2Array([
		tube + Vector2(-3, -6),
		tube + Vector2(5, -6),
		tube + Vector2(1, -18),
	]), Color("ff7a2a"))
	_dot(ci, tube + Vector2(1, -8), 2.2, Color("ffe08a"))
	_tilt = 0.0


static func _poster_fan(ci: CanvasItem) -> void:
	_tilt = 0.25
	var chest := _poster_hooded(ci, Color("3a4650"), Color("5d8a48"), 1.1, 2.0, "")
	var pivot := chest + Vector2(2, -16)
	_box(ci, Rect2(pivot.x - 4.0, pivot.y - 3.0, 10.0, 8.0), Color("2c343c"))
	var i := 0
	while i < 6:
		var ang := -1.3 + float(i) * 0.42
		var tip := pivot + Vector2(cos(ang), sin(ang)) * 18.0
		_line(ci, pivot, tip, Color("5a646e"), 2.2)
		i += 1
	_arc(ci, pivot, 16.0, -1.3, 0.9, 10, Color("d7e6e2"), 1.6)
	_tilt = 0.0


static func _poster_drum(ci: CanvasItem) -> void:
	_tilt = -0.4
	var chest := _poster_hooded(ci, Color("6a3a55"), Color("e6c36a"), 0.3, 1.0, "")
	var drum := chest + Vector2(8, 12)
	_ellipse(ci, drum, 12, 8, Color("8e2f2a"))
	_ellipse(ci, drum + Vector2(0, -3), 10, 3.4, Color("e6c36a"))
	_line(ci, chest + Vector2(-2, -4), chest + Vector2(-4, -28), Color("6a5438"), 2.2)
	_dot(ci, chest + Vector2(-4, -28), 2.2, Color("d7c4a2"))
	_court_note(ci, chest + Vector2(16, -30))
	_tilt = 0.0


static func _poster_crow(ci: CanvasItem) -> void:
	_tilt = 0.55
	var ink := Color("1c2228")
	var body := Vector2(2, -2)
	_ellipse(ci, Vector2(6, 16), 12, 3.0, Color(0, 0, 0, 0.22))
	_box(ci, Rect2(body.x - 12.0, body.y - 5.0, 24.0, 10.0), ink)
	_ellipse(ci, body + Vector2(10, -1), 3.0, 3.0, Color("7ec8ff"))
	var hubs: Array = [Vector2(-18, -14), Vector2(8, -16), Vector2(-14, 12), Vector2(16, 8)]
	var hub_i := 0
	while hub_i < hubs.size():
		var hub: Vector2 = body + (hubs[hub_i] as Vector2)
		_line(ci, body, hub, Color("8d97a3"), 1.6)
		var blade := Vector2(cos(0.6 + float(hub_i)), sin(0.6 + float(hub_i))) * 8.0
		_line(ci, hub - blade, hub + blade, Color("d7dde6"), 1.8)
		_dot(ci, hub, 1.6, Color("e6c36a"))
		hub_i += 1
	_tilt = 0.0


static func _poster_bomber(ci: CanvasItem) -> void:
	_tilt = -0.2
	var chest := _poster_hooded(ci, Color("241418"), Color("e24b3b"), 0.55, 2.0, "")
	var bomb := chest + Vector2(0, -26)
	_ellipse(ci, bomb, 8.0, 8.0, Color("1a1214"))
	_dot(ci, bomb + Vector2(1, -2), 2.4, Color("e24b3b"))
	_line(ci, bomb + Vector2(2, -6), bomb + Vector2(6, -14), Color("e7c07a"), 1.6)
	_line(ci, chest + Vector2(-6, -6), bomb + Vector2(-4, 4), Color("d7c4a2"), 2.6)
	_line(ci, chest + Vector2(6, -6), bomb + Vector2(4, 4), Color("d7c4a2"), 2.6)
	_tilt = 0.0


static func _poster_cow(ci: CanvasItem) -> void:
	_tilt = 0.35
	var hide := Color("8a5a32")
	var body := Vector2(0, 2)
	_ellipse(ci, Vector2(4, 16), 16, 3.2, Color(0, 0, 0, 0.26))
	_line(ci, body + Vector2(-10, 4), body + Vector2(-16, 14), Color("2a2420"), 3.0)
	_line(ci, body + Vector2(-2, 5), body + Vector2(2, 15), Color("2a2420"), 3.0)
	_line(ci, body + Vector2(8, 4), body + Vector2(6, 8), Color("2a2420"), 3.0)
	_ellipse(ci, body, 16, 8, hide)
	_ellipse(ci, body + Vector2(2, 4), 7, 3, Color("f0e2c8"))
	var head := body + Vector2(14, 6)
	_ellipse(ci, head, 6.2, 5.0, hide)
	_line(ci, head + Vector2(-2, -3), head + Vector2(-8, 2), Color("f4efe4"), 1.8)
	_line(ci, head + Vector2(1, -3), head + Vector2(2, 4), Color("f4efe4"), 1.8)
	_line(ci, body + Vector2(-14, -2), body + Vector2(-22, -8), hide, 1.8)
	_tilt = 0.0


static func _poster_smog(ci: CanvasItem) -> void:
	_tilt = -0.45
	var chest := _poster_hooded(ci, Color("c9a227"), Color("f4efe4"), 0.2, 0.0, "")
	_box(ci, Rect2(-18, chest.y, 8, 14), Color("b23a2f"))
	var nozzle := chest + Vector2(6, -22)
	_line(ci, chest + Vector2(-8, 4), nozzle, Color("2a3038"), 3.2)
	_box(ci, Rect2(nozzle.x - 2.0, nozzle.y - 3.0, 8.0, 6.0), Color("d7dde6"))
	_ellipse(ci, nozzle + Vector2(2, -14), 8, 6, Color(0.92, 0.93, 0.92, 0.55))
	_ellipse(ci, nozzle + Vector2(8, -24), 6, 5, Color(0.85, 0.86, 0.86, 0.4))
	_tilt = 0.0


static func _poster_buck(ci: CanvasItem) -> void:
	_tilt = 0.15
	var chest := _poster_hooded(ci, Color("3a4654"), Color("d7b56a"), 0.7, 6.0, "")
	var stock := chest + Vector2(-4, 8)
	var muzzle := chest + Vector2(20, 14)
	_line(ci, stock, muzzle, Color("2a3038"), 5.0)
	_box(ci, Rect2(muzzle.x, muzzle.y - 4.0, 12.0, 8.0), Color("1c1e22"))
	_line(ci, stock + Vector2(4, -2), stock + Vector2(2, 8), Color("6a5438"), 3.0)
	_tilt = 0.0


static func _poster_scope(ci: CanvasItem) -> void:
	_tilt = -0.15
	var chest := _poster_hooded(ci, Color("3d4a38"), Color("8d97a3"), 0.2, 1.0, "")
	var grip := chest + Vector2(4, 2)
	_arc(ci, grip, 16.0, -2.4, -0.2, 12, Color("8d97a3"), 2.4)
	_line(ci, grip + Vector2(-2, -15), grip + Vector2(6, 2), Color("f3e6c8"), 1.3)
	_line(ci, grip + Vector2(6, 2), grip + Vector2(2, 16), Color("f3e6c8"), 1.3)
	_tilt = 0.0


static func _poster_aria(ci: CanvasItem) -> void:
	_tilt = -0.25
	var chest := _poster_hooded(ci, Color("6a3a55"), Color("f4efe4"), 0.4, 1.0, "")
	_line(ci, chest + Vector2(-4, 0), chest + Vector2(-6, -24), Color("f4efe4"), 2.4)
	_ellipse(ci, chest + Vector2(-6, -28), 4.5, 5.0, Color("f4efe4"))
	_line(ci, chest + Vector2(4, 2), chest + Vector2(16, 8), Color("d7c4a2"), 2.4)
	_court_note(ci, chest + Vector2(18, -22))
	_court_note(ci, chest + Vector2(8, -32))
	_tilt = 0.0


static func _poster_beast(ci: CanvasItem, paint: String, _name: String) -> void:
	match paint:
		"walker":
			_poster_walker(ci)
		"runner":
			_poster_runner(ci)
		"howler":
			_poster_howler(ci)
		"viper":
			_poster_viper(ci)
		"storm":
			_poster_storm(ci)
		"herald":
			_poster_herald(ci)
		"shell":
			_poster_shell(ci)
		"moth":
			_poster_moth(ci)
		"elder":
			_poster_elder(ci)
		"glut":
			_poster_glut(ci)
		"brood":
			_poster_brood(ci)
		"oni":
			_poster_oni(ci)
		_:
			_poster_walker(ci)


static func _poster_walker(ci: CanvasItem) -> void:
	var cloth := Color("4e5a3a")
	_tilt = 0.35
	_ellipse(ci, Vector2(2, 18), 14, 3.4, Color(0, 0, 0, 0.28))
	_line(ci, Vector2(-6, 8), Vector2(-10, 17), cloth.darkened(0.3), 4.0)
	_line(ci, Vector2(4, 8), Vector2(8, 17), cloth, 4.0)
	_ellipse(ci, Vector2(0, 2), 12, 12, cloth)
	_ellipse(ci, Vector2(4, -12), 7, 7, Color("2a241c"))
	_dot(ci, Vector2(6, -12), 1.2, Color("d6f5a8"))
	_line(ci, Vector2(-2, 4), Vector2(-14, 16), Color("d5dde6"), 2.4)
	_tilt = 0.0


static func _poster_runner(ci: CanvasItem) -> void:
	var cloth := Color("5c6844")
	_tilt = -0.9
	_ellipse(ci, Vector2(10, 14), 16, 3.0, Color(0, 0, 0, 0.24))
	_line(ci, Vector2(-8, 4), Vector2(-18, 10), cloth.darkened(0.25), 3.6)
	_line(ci, Vector2(2, 6), Vector2(16, 12), cloth, 3.6)
	_ellipse(ci, Vector2(0, -2), 14, 8, cloth)
	_ellipse(ci, Vector2(12, -6), 6, 5.5, Color("2a241c"))
	_dot(ci, Vector2(14, -6), 1.1, Color("d6f5a8"))
	_line(ci, Vector2(4, 0), Vector2(18, -8), Color("c9c3b2"), 2.2)
	_tilt = 0.0


static func _poster_howler(ci: CanvasItem) -> void:
	var fur := Color("6a4a32")
	_ellipse(ci, Vector2(0, 18), 16, 4, Color(0, 0, 0, 0.28))
	_line(ci, Vector2(-6, 6), Vector2(-10, 16), fur.darkened(0.2), 4.4)
	_line(ci, Vector2(6, 6), Vector2(10, 16), fur, 4.4)
	_ellipse(ci, Vector2(0, -2), 14, 16, fur)
	_line(ci, Vector2(-4, -8), Vector2(-22, -20), fur, 5.0)
	_line(ci, Vector2(4, -8), Vector2(22, -18), fur, 5.0)
	_dot(ci, Vector2(-22, -20), 3.4, Color("5c4a3c"))
	_dot(ci, Vector2(22, -18), 3.4, Color("5c4a3c"))
	_ellipse(ci, Vector2(2, -20), 9, 8, fur)
	_ellipse(ci, Vector2(8, -20), 5, 4, Color("5c4a3c"))
	_poly(ci, PackedVector2Array([Vector2(-2, -26), Vector2(-6, -36), Vector2(2, -24)]), fur)
	_poly(ci, PackedVector2Array([Vector2(6, -26), Vector2(12, -36), Vector2(10, -22)]), fur.darkened(0.1))
	_dot(ci, Vector2(10, -20), 1.3, Color("d6f5a8"))


static func _poster_viper(ci: CanvasItem) -> void:
	var hide := Color("3d6a45")
	_ellipse(ci, Vector2(0, 16), 14, 3.2, Color(0, 0, 0, 0.24))
	_line(ci, Vector2(-14, 12), Vector2(-6, 4), hide, 7.0)
	_line(ci, Vector2(-6, 4), Vector2(8, 8), hide.lightened(0.08), 7.0)
	_line(ci, Vector2(8, 8), Vector2(4, -8), hide, 6.0)
	_line(ci, Vector2(4, -8), Vector2(14, -22), hide.lightened(0.12), 5.0)
	_ellipse(ci, Vector2(16, -26), 6, 5, hide)
	_dot(ci, Vector2(18, -27), 1.2, Color("e24b3b"))
	_line(ci, Vector2(20, -26), Vector2(28, -24), Color("e7d2b0"), 1.4)


static func _poster_storm(ci: CanvasItem) -> void:
	var cloth := Color("1c2438")
	_ellipse(ci, Vector2(0, 16), 12, 3, Color(0, 0, 0, 0.2))
	_tilt = -0.4
	_line(ci, Vector2(-4, 4), Vector2(-8, 16), cloth, 3.6)
	_line(ci, Vector2(5, 4), Vector2(4, 16), cloth.lightened(0.1), 3.6)
	_ellipse(ci, Vector2(0, -6), 12, 14, cloth)
	_ellipse(ci, Vector2(3, -20), 7, 7, Color("d5e8f6"))
	_line(ci, Vector2(2, -4), Vector2(4, -36), Color("7ec8ff"), 3.0)
	_dot(ci, Vector2(4, -38), 3.2, Color("e8f6ff"))
	_arc(ci, Vector2(4, -34), 10, -0.4, 2.2, 8, Color(0.6, 0.85, 1.0, 0.45), 1.6)
	_tilt = 0.0


static func _poster_herald(ci: CanvasItem) -> void:
	var cloth := Color("4a3048")
	_ellipse(ci, Vector2(0, 16), 14, 3.4, Color(0, 0, 0, 0.26))
	_line(ci, Vector2(-8, 8), Vector2(-12, 16), cloth.darkened(0.2), 4.0)
	_line(ci, Vector2(6, 10), Vector2(10, 16), cloth, 4.0)
	_ellipse(ci, Vector2(0, -2), 13, 12, cloth)
	_line(ci, Vector2(-4, -8), Vector2(-10, -22), Color("e6c36a"), 3.2)
	_line(ci, Vector2(4, -8), Vector2(12, -22), Color("e6c36a"), 3.2)
	_ellipse(ci, Vector2(1, -26), 8, 6, Color("e6c36a"))
	_ellipse(ci, Vector2(4, -16), 6, 6, Color("2a1820"))
	_dot(ci, Vector2(6, -16), 1.1, Color("e6c36a"))


static func _poster_shell(ci: CanvasItem) -> void:
	var iron := Color("7a8490")
	_ellipse(ci, Vector2(2, 14), 16, 3.4, Color(0, 0, 0, 0.28))
	_ellipse(ci, Vector2(0, 0), 18, 12, iron)
	_ellipse(ci, Vector2(0, -2), 12, 7, iron.lightened(0.12))
	_ellipse(ci, Vector2(14, 2), 6, 5, Color("8a9a78"))
	_dot(ci, Vector2(16, 1), 1.1, Color("1c140e"))
	_line(ci, Vector2(10, 6), Vector2(18, 12), iron.darkened(0.2), 3.0)


static func _poster_moth(ci: CanvasItem) -> void:
	var wing := Color("c4a574")
	var body := Color("5c4030")
	_ellipse(ci, Vector2(0, 14), 12, 3, Color(0, 0, 0, 0.2))
	_poly(ci, PackedVector2Array([
		Vector2(-4, -4), Vector2(-28, -18), Vector2(-22, 8), Vector2(-6, 6),
	]), wing)
	_poly(ci, PackedVector2Array([
		Vector2(4, -4), Vector2(28, -16), Vector2(22, 10), Vector2(6, 6),
	]), wing.lightened(0.08))
	_ellipse(ci, Vector2(0, -2), 6, 14, body)
	_ellipse(ci, Vector2(2, -16), 5, 5, body.lightened(0.1))
	_dot(ci, Vector2(4, -16), 1.1, Color("e6c36a"))


static func _poster_elder(ci: CanvasItem) -> void:
	var cloth := Color("4a4038")
	_tilt = 0.55
	_ellipse(ci, Vector2(4, 16), 14, 3.2, Color(0, 0, 0, 0.26))
	_line(ci, Vector2(-2, 6), Vector2(0, 16), cloth, 3.8)
	_line(ci, Vector2(6, 6), Vector2(12, 16), cloth.darkened(0.15), 3.8)
	_ellipse(ci, Vector2(2, -2), 12, 13, cloth)
	_ellipse(ci, Vector2(8, -14), 7, 7, Color("e6d3c0"))
	_line(ci, Vector2(4, 2), Vector2(2, 18), Color("c9c3b2"), 2.6)
	_dot(ci, Vector2(2, 18), 2.4, Color("6b4a32"))
	_tilt = 0.0


static func _poster_glut(ci: CanvasItem) -> void:
	var hide := Color("6a4030")
	_ellipse(ci, Vector2(0, 16), 20, 4, Color(0, 0, 0, 0.3))
	_ellipse(ci, Vector2(0, 4), 18, 14, hide)
	_ellipse(ci, Vector2(2, 8), 12, 8, Color("c4a070"))
	_line(ci, Vector2(-10, 8), Vector2(-16, 16), hide.darkened(0.15), 4.0)
	_line(ci, Vector2(10, 8), Vector2(16, 16), hide, 4.0)
	_ellipse(ci, Vector2(2, -12), 9, 8, hide.lightened(0.05))
	_dot(ci, Vector2(5, -12), 1.2, Color("1c140e"))
	_line(ci, Vector2(-6, 0), Vector2(-4, 8), hide.darkened(0.1), 3.4)
	_line(ci, Vector2(8, 0), Vector2(10, 8), hide, 3.4)


static func _poster_brood(ci: CanvasItem) -> void:
	var ink := Color("2a2428")
	var leg := Color("4a3840")
	_ellipse(ci, Vector2(0, 14), 14, 3, Color(0, 0, 0, 0.24))
	var leg_i := 0
	while leg_i < 6:
		var side := -1.0 if leg_i < 3 else 1.0
		var slot := float(leg_i % 3)
		var hip := Vector2(side * 4.0, -6.0 + slot * 6.0)
		var foot := hip + Vector2(side * 18.0, 12.0 - slot * 2.0)
		_line(ci, hip, foot, leg, 2.2)
		leg_i += 1
	_ellipse(ci, Vector2(-2, 2), 10, 8, ink)
	_ellipse(ci, Vector2(8, -4), 7, 6, ink.lightened(0.08))
	_dot(ci, Vector2(10, -6), 1.1, Color("c44536"))


static func _poster_oni(ci: CanvasItem) -> void:
	var hide := Color("6a3030")
	var iron := Color("3a4048")
	_ellipse(ci, Vector2(0, 20), 20, 4.6, Color(0, 0, 0, 0.32))
	_line(ci, Vector2(-8, 6), Vector2(-14, 18), iron, 5.0)
	_line(ci, Vector2(8, 6), Vector2(12, 18), iron, 5.0)
	_ellipse(ci, Vector2(0, -4), 18, 16, hide)
	_poly(ci, PackedVector2Array([Vector2(-14, -10), Vector2(-24, -4), Vector2(-8, -2)]), iron)
	_ellipse(ci, Vector2(2, -24), 9, 8, Color("1a1214"))
	_dot(ci, Vector2(6, -24), 1.3, Color("e23b3b"))
	_poly(ci, PackedVector2Array([Vector2(-4, -30), Vector2(-10, -44), Vector2(0, -30)]), Color("e6c36a"))
	_poly(ci, PackedVector2Array([Vector2(6, -30), Vector2(16, -42), Vector2(4, -28)]), Color("e6c36a"))
	_line(ci, Vector2(-8, -2), Vector2(-14, 6), hide, 4.0)
	_line(ci, Vector2(8, -2), Vector2(14, 6), hide, 4.0)
	_line(ci, Vector2(-6, -10), Vector2(-16, 16), Color("6a5438"), 3.6)
	_poly(ci, PackedVector2Array([
		Vector2(-20, 12),
		Vector2(-10, 14),
		Vector2(-16, 22),
	]), Color("d7dde6"))


# Stances drawn only on the start screen. The fight never calls these.
static func paint_gate(ci: CanvasItem, role: String) -> void:
	_tilt = 0.0
	match role:
		"hero":
			_gate_hero(ci)
		"saber":
			_gate_saber(ci)
		"archer":
			_gate_archer(ci)
		"firebow":
			_gate_firebow(ci)
		"shell":
			_gate_shell(ci)
		"viper":
			_gate_viper(ci)
	_tilt = 0.0


static func _gate_hero(ci: CanvasItem) -> void:
	var robe := Color("f4efe4")
	var scarf := Color("c44536")
	var skin := Color("f3d2b0")
	var steel := Color("d7dee8")
	var boot := Color("1c1e22")
	_ellipse(ci, Vector2(4, 18), 20, 4.2, Color(0, 0, 0, 0.32))
	_line(ci, Vector2(-4, 4), Vector2(-18, 16), boot, 4.4)
	_line(ci, Vector2(2, 2), Vector2(12, 8), boot, 4.2)
	_line(ci, Vector2(12, 8), Vector2(20, 16), boot, 4.0)
	_poly(ci, PackedVector2Array([
		Vector2(-10, -4),
		Vector2(4, -18),
		Vector2(12, 0),
		Vector2(0, 8),
	]), robe)
	_poly(ci, PackedVector2Array([
		Vector2(-8, -2),
		Vector2(-22, 2),
		Vector2(-18, 8),
		Vector2(-4, 2),
	]), scarf)
	_ellipse(ci, Vector2(8, -20), 6.4, 6.0, skin)
	_box(ci, Rect2(3.5, -22.5, 9.0, 3.2), Color("1a1e28"))
	_dot(ci, Vector2(11.5, -20), 1.15, Color("1c140e"))
	_line(ci, Vector2(-4, -2), Vector2(-16, 4), skin, 3.2)
	_line(ci, Vector2(2, -8), Vector2(16, -2), skin, 3.3)
	_line(ci, Vector2(14, -4), Vector2(36, 2), steel, 2.8)
	_poly(ci, PackedVector2Array([
		Vector2(34, 0),
		Vector2(40, 3),
		Vector2(33, 5),
	]), steel)


static func _gate_saber(ci: CanvasItem) -> void:
	var robe := Color("1a1216")
	var trim := Color("c44536")
	var skin := Color("f0c9a0")
	var steel := Color("e7eef6")
	var boot := Color("140e10")
	_ellipse(ci, Vector2(0, 18), 22, 4.2, Color(0, 0, 0, 0.32))
	_line(ci, Vector2(-6, 6), Vector2(-16, 17), boot, 4.6)
	_line(ci, Vector2(6, 6), Vector2(16, 17), boot, 4.6)
	_poly(ci, PackedVector2Array([
		Vector2(-11, -16),
		Vector2(11, -16),
		Vector2(13, 8),
		Vector2(-13, 8),
	]), robe)
	_line(ci, Vector2(-10, -4), Vector2(10, -2), trim, 2.4)
	_ellipse(ci, Vector2(2, -24), 6.6, 6.2, skin)
	_box(ci, Rect2(-3.5, -26.0, 11.0, 3.0), Color("120c10"))
	_dot(ci, Vector2(5.5, -24), 1.15, Color("1c140e"))
	_line(ci, Vector2(-2, -10), Vector2(-8, -30), skin, 3.4)
	_line(ci, Vector2(4, -10), Vector2(2, -32), skin, 3.4)
	_line(ci, Vector2(-10, -34), Vector2(22, 8), steel, 3.2)
	_poly(ci, PackedVector2Array([
		Vector2(20, 4),
		Vector2(28, 12),
		Vector2(16, 10),
	]), steel)


static func _gate_archer(ci: CanvasItem) -> void:
	var robe := Color("141820")
	var trim := Color("7dcea0")
	var skin := Color("f0c9a0")
	var wood := Color("6a5438")
	var boot := Color("101418")
	_ellipse(ci, Vector2(-2, 18), 18, 4.0, Color(0, 0, 0, 0.3))
	_line(ci, Vector2(-4, 6), Vector2(-14, 17), boot, 4.2)
	_line(ci, Vector2(4, 6), Vector2(8, 17), boot, 4.2)
	_poly(ci, PackedVector2Array([
		Vector2(-12, -18),
		Vector2(4, -14),
		Vector2(2, 8),
		Vector2(-10, 6),
	]), robe)
	_line(ci, Vector2(-8, -2), Vector2(0, 0), trim, 2.2)
	_ellipse(ci, Vector2(-2, -24), 6.2, 6.0, skin)
	_box(ci, Rect2(-7.0, -26.2, 10.0, 3.0), Color("0e1418"))
	_dot(ci, Vector2(1.2, -24), 1.1, Color("1c140e"))
	_line(ci, Vector2(0, -8), Vector2(14, -12), skin, 3.1)
	_line(ci, Vector2(-2, -6), Vector2(-4, -20), skin, 3.0)
	_arc(ci, Vector2(12, -10), 16.0, -1.15, 1.15, 12, wood, 2.6)
	_line(ci, Vector2(12, -26), Vector2(-2, -18), Color("e7e2d4"), 1.3)
	_line(ci, Vector2(-2, -18), Vector2(12, 6), Color("e7e2d4"), 1.3)
	_line(ci, Vector2(-2, -18), Vector2(30, -16), Color("c9b48a"), 1.8)
	_poly(ci, PackedVector2Array([
		Vector2(28, -18),
		Vector2(34, -16),
		Vector2(28, -14),
	]), Color("d7dee8"))


static func _gate_firebow(ci: CanvasItem) -> void:
	var cloth := Color("2a2420")
	var trim := Color("e24b3b")
	var skin := Color("e7c2a4")
	_ellipse(ci, Vector2(-2, 18), 18, 4.0, Color(0, 0, 0, 0.3))
	_line(ci, Vector2(-8, 6), Vector2(-16, 16), Color("1a1614"), 4.2)
	_line(ci, Vector2(4, 8), Vector2(12, 16), Color("1a1614"), 4.2)
	_poly(ci, PackedVector2Array([
		Vector2(-4, -20),
		Vector2(8, -12),
		Vector2(2, 8),
		Vector2(-12, 4),
	]), cloth)
	_line(ci, Vector2(-6, -4), Vector2(2, -2), trim, 2.2)
	_ellipse(ci, Vector2(2, -22), 6.0, 5.6, skin)
	_poly(ci, PackedVector2Array([
		Vector2(-4, -28),
		Vector2(8, -26),
		Vector2(6, -18),
		Vector2(-6, -18),
	]), cloth)
	_dot(ci, Vector2(4, -22), 1.15, Color("ffd0a0"))
	_line(ci, Vector2(-2, -6), Vector2(8, -2), skin, 3.0)
	_line(ci, Vector2(6, -4), Vector2(18, -14), Color("3a4048"), 5.0)
	_box(ci, Rect2(14, -20, 10, 8), Color("5a3030"))
	_poly(ci, PackedVector2Array([
		Vector2(22, -18),
		Vector2(36, -22),
		Vector2(34, -12),
		Vector2(22, -12),
	]), Color("ff7a2a"))
	_poly(ci, PackedVector2Array([
		Vector2(30, -20),
		Vector2(42, -18),
		Vector2(32, -14),
	]), Color("ffe08a"))


static func _gate_shell(ci: CanvasItem) -> void:
	var plate := Color("6e7886")
	var rim := Color("e7eef6")
	var skin := Color("7f9474")
	_tilt = -0.45
	_ellipse(ci, Vector2(4, 16), 22, 4.4, Color(0, 0, 0, 0.3))
	_line(ci, Vector2(-14, 6), Vector2(-18, 16), skin, 3.6)
	_line(ci, Vector2(-4, 8), Vector2(-2, 16), skin, 3.4)
	_line(ci, Vector2(8, 6), Vector2(14, 15), skin, 3.4)
	_ellipse(ci, Vector2(2, 0), 20, 12, plate)
	_ellipse(ci, Vector2(6, -2), 12, 7, plate.lightened(0.12))
	_arc(ci, Vector2(2, 0), 18.0, 3.5, 6.1, 12, rim, 2.8)
	_ellipse(ci, Vector2(18, 2), 5.4, 4.4, skin)
	_dot(ci, Vector2(20, 1), 1.2, Color("1a140c"))
	_line(ci, Vector2(14, 6), Vector2(24, 2), plate.darkened(0.15), 3.2)
	_tilt = 0.0


static func _gate_viper(ci: CanvasItem) -> void:
	var hide := Color("2f6a45")
	var belly := Color("8a9a62")
	_ellipse(ci, Vector2(-4, 16), 16, 3.4, Color(0, 0, 0, 0.26))
	_line(ci, Vector2(-18, 14), Vector2(-8, 6), hide, 7.2)
	_line(ci, Vector2(-8, 6), Vector2(-14, -6), hide.darkened(0.12), 6.4)
	_line(ci, Vector2(-14, -6), Vector2(2, -2), hide, 6.0)
	_ellipse(ci, Vector2(-16, 12), 3.2, 1.6, belly)
	_ellipse(ci, Vector2(-10, 0), 2.8, 1.4, belly)
	_line(ci, Vector2(2, -2), Vector2(16, -16), hide.lightened(0.08), 5.2)
	_ellipse(ci, Vector2(20, -18), 6.4, 4.6, hide.lightened(0.06))
	_dot(ci, Vector2(22, -19), 1.3, Color("e24b3b"))
	_line(ci, Vector2(24, -17), Vector2(32, -14), Color("f4f4f0"), 1.5)
	_line(ci, Vector2(24, -15), Vector2(31, -12), Color("f4f4f0"), 1.5)
	_poly(ci, PackedVector2Array([
		Vector2(16, -14),
		Vector2(14, -24),
		Vector2(22, -16),
	]), hide.darkened(0.18))

